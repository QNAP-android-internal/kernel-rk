// SPDX-License-Identifier: GPL-2.0-only
/*
 * MTD driver for NETSOL S3Axx04x0M SPI MRAM
 *
 * The S3Axx04x0M family is a STT-MRAM with single/dual/quad SPI
 * interface (1Mb ~ 16Mb, 1.8V/3.3V). This driver uses the single SPI
 * (1-1-1) SDR mode by default and, when the controller and board
 * wiring allow it, switches the memory array ops to quad (4-4-4) and
 * optionally enters QPI mode. It talks to the device through the
 * spi-mem framework, so it can be attached to any spi-mem capable
 * controller, e.g. the Rockchip SFC or FSPI.
 *
 * The device is byte writable and needs no erase operation, so it is
 * registered as a MTD_NORFLASH device with the MTD_NO_ERASE flag set,
 * just like the no-erase SPI NOR parts handled by spi-nor.
 *
 * Datasheet: S3Axx04x0M rev 2.0 (Jul. 2025), Netsol Corporation.
 *
 * Copyright (c) 2026 Rockchip Electronics Co., Ltd.
 */

#include <linux/delay.h>
#include <linux/module.h>
#include <linux/mtd/mtd.h>
#include <linux/mutex.h>
#include <linux/printk.h>
#include <linux/sizes.h>
#include <linux/slab.h>
#include <linux/spi/spi-mem.h>

/* Control instructions (1-0-0) */
#define MRAM_OP_WREN		0x06	/* Write Enable */
#define MRAM_OP_DPDE		0xb9	/* Enter Deep Power Down */
#define MRAM_OP_DPDX		0xab	/* Exit Deep Power Down */

/* QPI mode instructions: all ops run 4-4-4 once QPI is entered */
#define MRAM_OP_QPIEN		0x38	/* Enter QPI Mode */
#define MRAM_OP_QPIEX		0xff	/* Exit QPI Mode */

/* Read register instructions (1-0-1) */
#define MRAM_OP_RDSR		0x05	/* Read Status Register */
#define MRAM_OP_RDID		0x9f	/* Read Device ID, 4 bytes */
#define MRAM_OP_RDC1		0x35	/* Read Configuration Register 1 */
#define MRAM_OP_RDC2		0x3f	/* Read Configuration Register 2 */
#define MRAM_OP_RDC3		0x44	/* Read Configuration Register 3 */
#define MRAM_OP_RDC4		0x45	/* Read Configuration Register 4 */
#define MRAM_OP_WRCX		0x87	/* Write Configuration Register */

/*
 * Output driver strength selection, CR3 DRV[2:0]. Impedance per setting
 * (3.3V / 1.8V):
 * 0: 36 / 35 ohm  1: 100 / 95 ohm  2: 75 / 63 ohm  3: 60 / 50 ohm
 * 4: 48 / 40 ohm  5: 41 / 30 ohm   6: 29 / 26 ohm  7: 24 / 22 ohm
 */
#define MRAM_C3_DRV_SHIFT	5
#define MRAM_C3_DRV_MASK	(0x7 << MRAM_C3_DRV_SHIFT)
#define MRAM_C3_DRV_MAX		7
#define MRAM_DRV_IS_SET(val, drv) \
	(((val) & MRAM_C3_DRV_MASK) == ((drv) << MRAM_C3_DRV_SHIFT))

/* Memory array instructions: single and quad line share the same commands */
#define MRAM_OP_RDFT		0x0b	/* Read Memory Array */
#define MRAM_OP_WRTE		0x02	/* Write Memory Array */

/* Device identification register: ID[31:24] manufacturer, ID[11:8] density */
#define MRAM_MFG_ID_NETSOL	0xd9
#define MRAM_DENSITY_MIN	1	/* 1Mb */
#define MRAM_DENSITY_MAX	5	/* 16Mb */
#define MRAM_DENSITY_MASK	0xf
#define MRAM_1MB_BYTES		SZ_128K
#define MRAM_MAX_SIZE		(MRAM_1MB_BYTES << (MRAM_DENSITY_MAX - 1))

/* AC timing */
#define MRAM_EXIT_DPD_US	25

/* 24-bit address */
#define MRAM_ADDR_LEN		3

/* Dummy cycles (XIP + read latency) */
#define MRAM_XIP_X1_CYCLES	8
#define MRAM_XIP_X4_CYCLES	2
#define MRAM_LATENCY_CYCLES	8

#define MRAM_ID_LENGTH_MAX	4
#define MRAM_CR_LENGTH		4
#define MRAM_BUF_LENGTH_MAX	4 /* max(ID, CR, ...)*/

struct mram {
	struct spi_mem *mem;
	size_t iosize;		/* max data bytes per op, as clamped by controller */
	struct mutex lock;	/* serializes access to the SPI bus */
	struct mtd_info mtd;
	u8 read_opcode;
	u8 program_opcode;
	u8 addr_nbytes;
	u8 read_dummy;		/* read dummy cycles */
	u8 read_proto;		/* read buswidth: 1 = 1-1-1, 4 = 4-4-4 */
	u8 write_proto;		/* write buswidth: 1 = 1-1-1, 4 = 4-4-4 */
	u8 reg_proto;		/* reg/control ops buswidth, 4 in QPI mode */
	bool qpi;		/* device is in QPI mode */
	bool deep_power_down;
	void *tmp_buf;		/* DMA-safe buffer for ID/status reads */
};

static inline struct mram *to_mram(struct mtd_info *mtd)
{
	return container_of(mtd, struct mram, mtd);
}

static int mram_exec_op(struct mram *mram, struct spi_mem_op *op)
{
	int ret;

	ret = spi_mem_adjust_op_size(mram->mem, op);
	if (ret)
		return ret;

	return spi_mem_exec_op(mram->mem, op);
}

static void mram_setup_op(struct spi_mem_op *op, u8 proto)
{
	op->cmd.buswidth = proto;
	op->addr.buswidth = proto;
	op->dummy.buswidth = proto;
	op->data.buswidth = proto;
}

/*
 * Query the controller's max data size per op once, so that array reads and
 * writes can be explicitly chunked to it. No bus traffic is involved.
 */
static void mram_query_iosize(struct mram *mram)
{
	struct spi_mem_op op =
		SPI_MEM_OP(SPI_MEM_OP_CMD(mram->read_opcode, 1),
			   SPI_MEM_OP_ADDR(mram->addr_nbytes, 0, 1),
			   SPI_MEM_OP_DUMMY(0, 1),
			   SPI_MEM_OP_DATA_IN(MRAM_MAX_SIZE, NULL, 1));
	struct device *dev = &mram->mem->spi->dev;
	int ret;

	mram_setup_op(&op, mram->read_proto);

	/* convert the dummy cycles to the number of bytes */
	op.dummy.nbytes = (mram->read_dummy * op.dummy.buswidth) / 8;

	ret = spi_mem_adjust_op_size(mram->mem, &op);
	if (ret || !op.data.nbytes)
		op.data.nbytes = 1;

	mram->iosize = op.data.nbytes;

	dev_info(dev, "controller iosize %zu bytes per op\n", mram->iosize);
}

static int mram_read_id(struct mram *mram, u8 *id)
{
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_RDID, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_DATA_IN(MRAM_ID_LENGTH_MAX, id, 1));

	mram_setup_op(&op, mram->reg_proto);

	return mram_exec_op(mram, &op);
}

static int mram_read_register(struct mram *mram, u8 opcode, u8 *status)
{
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(opcode, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_DATA_IN(1, status, 1));

	mram_setup_op(&op, mram->reg_proto);

	return mram_exec_op(mram, &op);
}

static int mram_write_enable(struct mram *mram)
{
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_WREN, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_NO_DATA);

	mram_setup_op(&op, mram->reg_proto);

	return mram_exec_op(mram, &op);
}

static int mram_write_register(struct mram *mram, const u_char *buf)
{
	struct spi_mem_op op =
		SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_WRCX, 1),
			   SPI_MEM_OP_NO_ADDR,
			   SPI_MEM_OP_NO_DUMMY,
			   SPI_MEM_OP_DATA_OUT(MRAM_CR_LENGTH, buf, 1));
	int ret;

	ret = mram_write_enable(mram);
	if (ret)
		return ret;

	mram_setup_op(&op, mram->reg_proto);

	return mram_exec_op(mram, &op);
}

static int mram_do_read(struct mram *mram, loff_t from, u_char *buf,
			size_t len)
{
	while (len) {
		size_t chunk = min_t(size_t, len, mram->iosize);
		struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(mram->read_opcode, 1),
				   SPI_MEM_OP_ADDR(mram->addr_nbytes, from, 1),
				   SPI_MEM_OP_DUMMY(0, 1),
				   SPI_MEM_OP_DATA_IN(chunk, buf, 1));
		int ret;

		mram_setup_op(&op, mram->read_proto);

		op.dummy.nbytes = (mram->read_dummy * op.dummy.buswidth) / 8;

		ret = mram_exec_op(mram, &op);
		if (ret)
			return ret;

		from += chunk;
		buf += chunk;
		len -= chunk;
	}

	return 0;
}

static int mram_do_write(struct mram *mram, loff_t to, const u_char *buf,
			 size_t len, size_t *retlen)
{
	*retlen = 0;

	while (len) {
		size_t chunk = min_t(size_t, len, mram->iosize);
		struct spi_mem_op op =
			SPI_MEM_OP(SPI_MEM_OP_CMD(mram->program_opcode, 1),
				   SPI_MEM_OP_ADDR(mram->addr_nbytes, to, 1),
				   SPI_MEM_OP_NO_DUMMY,
				   SPI_MEM_OP_DATA_OUT(chunk, buf, 1));
		int ret;

		ret = mram_write_enable(mram);
		if (ret)
			return ret;

		mram_setup_op(&op, mram->write_proto);

		ret = mram_exec_op(mram, &op);
		if (ret)
			return ret;

		to += chunk;
		buf += chunk;
		len -= chunk;
		*retlen += chunk;
	}

	return 0;
}

static int mram_size_from_id(struct mram *mram, const u8 *id, u32 *size)
{
	struct device *dev = &mram->mem->spi->dev;
	u8 density;

	density = id[2] & MRAM_DENSITY_MASK;
	if (id[0] == MRAM_MFG_ID_NETSOL &&
	    density >= MRAM_DENSITY_MIN && density <= MRAM_DENSITY_MAX) {
		*size = MRAM_1MB_BYTES << (density - 1);
		return 0;
	}

	dev_err(dev, "unknown device ID %4phD\n", id);

	return -ENODEV;
}

static bool mram_quad_read_supported(struct mram *mram)
{
	struct spi_mem_op op =
		SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_RDFT, 1),
			   SPI_MEM_OP_ADDR(MRAM_ADDR_LEN, 0, 1),
			   SPI_MEM_OP_DUMMY(((MRAM_LATENCY_CYCLES + MRAM_XIP_X4_CYCLES) * 4) / 8, 1),
			   SPI_MEM_OP_DATA_IN(1, NULL, 1));

	mram_setup_op(&op, 4);

	return spi_mem_supports_op(mram->mem, &op);
}

static bool mram_quad_write_supported(struct mram *mram)
{
	struct spi_mem_op op =
		SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_WRTE, 1),
			   SPI_MEM_OP_ADDR(MRAM_ADDR_LEN, 0, 1),
			   SPI_MEM_OP_NO_DUMMY,
			   SPI_MEM_OP_DATA_OUT(1, NULL, 1));

	mram_setup_op(&op, 4);

	return spi_mem_supports_op(mram->mem, &op);
}

static int mram_qpi_enable(struct mram *mram)
{
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_QPIEN, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_NO_DATA);

	return mram_exec_op(mram, &op);
}

static void mram_setup_protocols(struct mram *mram)
{
	struct device *dev = &mram->mem->spi->dev;
	int ret;

	mram->read_opcode = MRAM_OP_RDFT;
	mram->program_opcode = MRAM_OP_WRTE;
	mram->addr_nbytes = MRAM_ADDR_LEN;
	mram->read_dummy = MRAM_LATENCY_CYCLES + MRAM_XIP_X1_CYCLES;
	mram->read_proto = 1;
	mram->write_proto = 1;
	mram->reg_proto = 1;
	mram->qpi = false;

	if (mram_quad_read_supported(mram) && mram_quad_write_supported(mram)) {
		ret = mram_qpi_enable(mram);
		if (ret) {
			dev_err(dev, "failed to enter QPI mode (%d)\n", ret);
			return;
		}

		mram->read_proto = 4;
		mram->write_proto = 4;
		mram->reg_proto = 4;
		mram->read_dummy = MRAM_LATENCY_CYCLES + MRAM_XIP_X4_CYCLES;
		mram->qpi = true;
	}
}

static int mram_qpi_disable(struct mram *mram)
{
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_QPIEX, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_NO_DATA);

	mram_setup_op(&op, 4);

	return mram_exec_op(mram, &op);
}

static int mram_deep_power_down_enter(struct mram *mram)
{
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_DPDE, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_NO_DATA);

	mram_setup_op(&op, mram->reg_proto);

	return mram_exec_op(mram, &op);
}

static int netsol_mram_read(struct mtd_info *mtd, loff_t from, size_t len,
			    size_t *retlen, u_char *buf)
{
	struct mram *mram = to_mram(mtd);
	int ret;

	mutex_lock(&mram->lock);
	ret = mram_do_read(mram, from, buf, len);
	mutex_unlock(&mram->lock);
	if (!ret)
		*retlen = len;

	return ret;
}

static int netsol_mram_write(struct mtd_info *mtd, loff_t to, size_t len,
			     size_t *retlen, const u_char *buf)
{
	struct mram *mram = to_mram(mtd);
	size_t written = 0;
	int ret;

	mutex_lock(&mram->lock);
	ret = mram_do_write(mram, to, buf, len, &written);
	mutex_unlock(&mram->lock);

	*retlen = written;

	return ret;
}

static int mram_deep_power_down_exit(struct mram *mram)
{
	struct spi_mem_op op = SPI_MEM_OP(SPI_MEM_OP_CMD(MRAM_OP_DPDX, 1),
					  SPI_MEM_OP_NO_ADDR,
					  SPI_MEM_OP_NO_DUMMY,
					  SPI_MEM_OP_NO_DATA);
	int ret;

	mram_setup_op(&op, mram->reg_proto);

	ret = mram_exec_op(mram, &op);
	if (ret)
		return ret;

	usleep_range(MRAM_EXIT_DPD_US, MRAM_EXIT_DPD_US + 10);

	return 0;
}

static int netsol_mram_probe(struct spi_mem *mem)
{
	struct device *dev = &mem->spi->dev;
	struct mram *mram;
	struct mtd_info *mtd;
	u8 cr_orig[MRAM_CR_LENGTH];
	u8 *id, *val;
	u32 size;
	u32 drv;
	bool have_drv = false;
	int ret;

	mram = devm_kzalloc(dev, sizeof(*mram), GFP_KERNEL);
	if (!mram)
		return -ENOMEM;

	mram->mem = mem;

	ret = devm_mutex_init(dev, &mram->lock);
	if (ret)
		return ret;

	mram->tmp_buf = devm_kzalloc(dev, MRAM_BUF_LENGTH_MAX, GFP_KERNEL);
	if (!mram->tmp_buf)
		return -ENOMEM;

	mram->deep_power_down = device_property_read_bool(dev, "netsol,deep-power-down");

	ret = device_property_read_u32(dev, "netsol,driver-strength", &drv);
	if (!ret) {
		if (drv > MRAM_C3_DRV_MAX) {
			dev_err(dev, "invalid driver strength %u\n", drv);
			return -EINVAL;
		}
		have_drv = true;
	}

	mram_setup_protocols(mram);
	mram_query_iosize(mram);

	id = mram->tmp_buf;
	ret = mram_read_id(mram, id);
	if (ret)
		return dev_err_probe(dev, ret, "failed to read device ID\n");
	ret = mram_size_from_id(mram, id, &size);
	if (ret)
		return ret;
	dev_info(dev, "device ID %4phD\n", id);

	dev_info(dev, "read %u-%u-%u, write %u-%u-%u, reg %u-%u-%u\n",
		 mram->read_proto, mram->read_proto, mram->read_proto,
		 mram->write_proto, mram->write_proto, mram->write_proto,
		 mram->reg_proto, mram->reg_proto, mram->reg_proto);

	val = mram->tmp_buf;
	ret = mram_read_register(mram, MRAM_OP_RDC1, &val[0]);
	if (ret) {
		dev_err(dev, "read cr1 failed, ret=%d\n", ret);
		return ret;
	}
	ret = mram_read_register(mram, MRAM_OP_RDC2, &val[1]);
	if (ret) {
		dev_err(dev, "read cr2 failed, ret=%d\n", ret);
		return ret;
	}
	ret = mram_read_register(mram, MRAM_OP_RDC3, &val[2]);
	if (ret) {
		dev_err(dev, "read cr3 failed, ret=%d\n", ret);
		return ret;
	}
	ret = mram_read_register(mram, MRAM_OP_RDC4, &val[3]);
	if (ret) {
		dev_err(dev, "read cr4 failed, ret=%d\n", ret);
		return ret;
	}

	dev_info(dev, "C1=%x, C2=%x, C3=%x, C4=%x\n", val[0], val[1], val[2], val[3]);
	dev_info(dev, "readLatency=%u cycles, DriverStrength=%u\n",
		 val[1] & 0x0F, (val[2] & MRAM_C3_DRV_MASK) >> MRAM_C3_DRV_SHIFT);

	if (have_drv && !MRAM_DRV_IS_SET(val[2], drv)) {
		val[2] &= ~MRAM_C3_DRV_MASK;
		val[2] |= drv << MRAM_C3_DRV_SHIFT;
		ret = mram_write_register(mram, val);
		if (ret) {
			dev_err(dev, "write register failed, ret=%d\n", ret);
			return ret;
		}

		memcpy(cr_orig, val, 4);
		mram_read_register(mram, MRAM_OP_RDC1, &val[0]);
		mram_read_register(mram, MRAM_OP_RDC2, &val[1]);
		mram_read_register(mram, MRAM_OP_RDC3, &val[2]);
		mram_read_register(mram, MRAM_OP_RDC4, &val[3]);
		dev_info(dev, "read back C1=%x, C2=%x, C3=%x, C4=%x\n", val[0], val[1], val[2], val[3]);
		if (memcmp(cr_orig, val, 4)) {
			dev_err(dev, "write register recheck failed, ret=%d\n", ret);
			return -EIO;
		}
	}

	mtd = &mram->mtd;
	mtd->dev.parent = dev;
	mtd->name = spi_mem_get_name(mem);
	mtd->type = MTD_NORFLASH;
	mtd->flags = MTD_CAP_NORFLASH | MTD_NO_ERASE;
	mtd->writesize = 1;
	mtd->writebufsize = 1;
	mtd->erasesize = 0;
	mtd->size = size;
	mtd->_read = netsol_mram_read;
	mtd->_write = netsol_mram_write;

	mtd_set_of_node(mtd, dev->of_node);

	spi_mem_set_drvdata(mem, mram);

	ret = mtd_device_register(mtd, NULL, 0);
	if (ret)
		return dev_err_probe(dev, ret, "failed to register mtd device\n");

	return 0;
}

static int netsol_mram_remove(struct spi_mem *mem)
{
	struct mram *mram = spi_mem_get_drvdata(mem);
	int ret;

	ret = mtd_device_unregister(&mram->mtd);
	if (ret) {
		dev_err(&mem->spi->dev, "failed to unregister mtd device (%d)\n", ret);
		return ret;
	}

	if (mram->qpi)
		mram_qpi_disable(mram);

	return 0;
}

static int netsol_mram_suspend(struct device *dev)
{
	struct spi_mem *mem = spi_get_drvdata(to_spi_device(dev));
	struct mram *mram = spi_mem_get_drvdata(mem);
	int ret;

	if (!mram->deep_power_down)
		return 0;

	mutex_lock(&mram->lock);
	ret = mram_deep_power_down_enter(mram);
	mutex_unlock(&mram->lock);

	return ret;
}

static int netsol_mram_resume(struct device *dev)
{
	struct spi_mem *mem = spi_get_drvdata(to_spi_device(dev));
	struct mram *mram = spi_mem_get_drvdata(mem);
	int ret;

	if (!mram->deep_power_down)
		return 0;

	mutex_lock(&mram->lock);
	ret = mram_deep_power_down_exit(mram);
	mutex_unlock(&mram->lock);

	return ret;
}

static DEFINE_SIMPLE_DEV_PM_OPS(netsol_mram_pm_ops, netsol_mram_suspend, netsol_mram_resume);

static const struct of_device_id netsol_mram_of_match[] = {
	{ .compatible = "netsol,mram" },
	{ /* sentinel */ }
};
MODULE_DEVICE_TABLE(of, netsol_mram_of_match);

static struct spi_mem_driver netsol_mram_driver = {
	.spidrv = {
		.driver = {
			.name		= "netsol_mram",
			.of_match_table	= netsol_mram_of_match,
			.pm		= pm_sleep_ptr(&netsol_mram_pm_ops),
		},
	},
	.probe		= netsol_mram_probe,
	.remove		= netsol_mram_remove,
};
module_spi_mem_driver(netsol_mram_driver);

MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("MTD driver for NETSOL S3Axx04x0M SPI MRAM");
