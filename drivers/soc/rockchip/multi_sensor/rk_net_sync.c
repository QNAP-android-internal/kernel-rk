// SPDX-License-Identifier: GPL-2.0-only
/*
 * rk_net_sync.c
 *
 * In-kernel net sync control receiver + RT sampler scheduler.
 *  rk_net_sync: rk-multisensor-net-sync {
 *      compatible = "rockchip,rk-multisensor-net-sync";
 *      pwms = <&pwm12 0 33333333 0>;
 *      status = "okay";
 *  };
 */

#include <linux/bitops.h>
#include <linux/crc32c.h>
#include <linux/delay.h>
#include <linux/errno.h>
#include <linux/hrtimer.h>
#include <linux/in.h>
#include <linux/inet.h>
#include <linux/init.h>
#include <linux/ip.h>
#include <linux/kernel.h>
#include <linux/kthread.h>
#include <linux/ktime.h>
#include <linux/module.h>
#include <linux/moduleparam.h>
#include <linux/mutex.h>
#include <linux/net.h>
#include <linux/netfilter.h>
#include <linux/netfilter_ipv4.h>
#include <linux/platform_device.h>
#include <linux/processor.h>
#include <linux/pwm.h>
#include <linux/sched.h>
#include <linux/skbuff.h>
#include <linux/slab.h>
#include <linux/socket.h>
#include <linux/spinlock.h>
#include <linux/string.h>
#include <linux/types.h>
#include <linux/udp.h>
#include <linux/wait.h>

#include <net/net_namespace.h>
#include <net/sock.h>

#include <asm/byteorder.h>
#include <asm/unaligned.h>

#include <linux/byteorder/generic.h>

#define SYNC_MAGIC_U32                  0x53594e43U /* "SYNC" */
#define SYNC_VERSION                    1

#define SYNC_TYPE_START                 1
#define SYNC_TYPE_END                   2

#define SENSOR_MASK_CAMERA              BIT(0)
#define SENSOR_MASK_IMU                 BIT(1)
#define SENSOR_MASK_LIDAR               BIT(2)
#define SYNC_MAX_TX_DST			16

static ushort sync_udp_port = 39000;
module_param(sync_udp_port, ushort, 0644);
MODULE_PARM_DESC(sync_udp_port, "Sync control UDP destination port");

static uint start_guard_ms = 5;
module_param(start_guard_ms, uint, 0644);
MODULE_PARM_DESC(start_guard_ms, "Drop sync_start if t_start is within this lead time");

static bool tx_master_enable = true;
module_param(tx_master_enable, bool, 0644);
MODULE_PARM_DESC(tx_master_enable, "Enable master TX with kernel UDP socket");

static char *tx_dst_ipv4_list = "255.255.255.255";
module_param(tx_dst_ipv4_list, charp, 0644);
MODULE_PARM_DESC(tx_dst_ipv4_list,
		 "Comma-separated Master destination IPv4 list");

static char *tx_bind_ifname = "eth0";
module_param(tx_bind_ifname, charp, 0644);
MODULE_PARM_DESC(tx_bind_ifname, "Optional bind-to-device interface name");

static uint tx_start_delay_ms = 5000;
module_param(tx_start_delay_ms, uint, 0644);
MODULE_PARM_DESC(tx_start_delay_ms, "Master start packet t_start lead time in ms");

static uint tx_end_delay_ms = 5000;
module_param(tx_end_delay_ms, uint, 0644);
MODULE_PARM_DESC(tx_end_delay_ms, "Master end packet t_end lead time in ms");

static uint tx_repeat = 1;
module_param(tx_repeat, uint, 0644);
MODULE_PARM_DESC(tx_repeat,
		 "Maximum send attempts per destination for each Wi-Fi sync packet");

static uint tx_repeat_interval_ms = 10;
module_param(tx_repeat_interval_ms, uint, 0644);
MODULE_PARM_DESC(tx_repeat_interval_ms,
		 "Retry interval for a failed Wi-Fi sync packet destination in ms");

static uint pwm_duty_ns = 10000000;
module_param(pwm_duty_ns, uint, 0644);
MODULE_PARM_DESC(pwm_duty_ns, "PWM duty cycle in ns (default 10ms)");

static int rt_bind_cpu = -1;
module_param(rt_bind_cpu, int, 0644);
MODULE_PARM_DESC(rt_bind_cpu, "Bind RT sampler thread to this CPU (-1 disables binding)");

enum sync_state {
	SYNC_STATE_IDLE = 0,
	SYNC_STATE_ARMED,
	SYNC_STATE_RUNNING,
	SYNC_STATE_STOPPING,
};

struct sync_pkt {
	__be32 magic;
	u8 version;
	u8 type;
	__be16 reserved;
	__be32 seq;
	__be64 t_ns;
	__be32 checksum;
} __packed;

struct sync_ctx {
	spinlock_t lock;		/* Protects all fields below */
	wait_queue_head_t wq;

	bool online;
	enum sync_state state;
	u32 seq;
	s64 t_start_ns;

	bool stop_valid;
	s64 t_end_ns;

	struct task_struct *thread;
	struct nf_hook_ops nf_hook;

	struct socket *tx_sock;
	struct sockaddr_in tx_dst[SYNC_MAX_TX_DST];
	unsigned int tx_dst_count;
	u32 tx_last_seq;

	struct pwm_device *pwm;
	struct device *dev;
};

static DEFINE_MUTEX(g_mutex_lock);
static struct sync_ctx *g_ctx;

static int tx_send_start_trig;
static int tx_send_end_trig;

static inline bool seq_is_newer(u32 seq, u32 last)
{
	return (s32)(seq - last) > 0;
}

static inline u32 sync_crc32c(const void *buf, size_t len)
{
	return crc32c(~0U, buf, len) ^ ~0U;
}

static int sync_sleep_abs_tai_ns(s64 abs_ns)
{
	ktime_t expires = ns_to_ktime(abs_ns);

	set_current_state(TASK_INTERRUPTIBLE);

	return schedule_hrtimeout_range_clock(&expires, 0, HRTIMER_MODE_ABS,
					      CLOCK_TAI);
}

static void sync_set_idle_locked(struct sync_ctx *ctx)
{
	ctx->state = SYNC_STATE_IDLE;
	ctx->stop_valid = false;
	ctx->t_end_ns = 0;
	ctx->t_start_ns = 0;
}

static int sync_validate_pkt(const struct sync_pkt *pkt)
{
	u32 checksum;

	if (get_unaligned_be32(&pkt->magic) != SYNC_MAGIC_U32)
		return -EINVAL;

	if (pkt->version != SYNC_VERSION)
		return -EINVAL;

	if (pkt->type != SYNC_TYPE_START && pkt->type != SYNC_TYPE_END)
		return -EINVAL;

	checksum = sync_crc32c(pkt, offsetof(struct sync_pkt, checksum));
	if (checksum != get_unaligned_be32(&pkt->checksum))
		return -EINVAL;

	return 0;
}

static void sync_apply(struct sync_ctx *ctx, const struct sync_pkt *pkt)
{
	unsigned long flags;
	s64 t_ns;
	u32 seq;
	s64 now_ns;
	s64 min_lead_ns;
	u8 type;
	bool applied = false;

	type = pkt->type;
	seq = get_unaligned_be32(&pkt->seq);
	t_ns = (s64)get_unaligned_be64(&pkt->t_ns);
	now_ns = ktime_get_clocktai_ns();
	min_lead_ns = (s64)start_guard_ms * NSEC_PER_MSEC;

	if (t_ns <= now_ns + min_lead_ns && type == SYNC_TYPE_START) {
		dev_warn_ratelimited(ctx->dev, "drop sync_packet seq=%u t_ns=%lld now=%lld\n",
				     seq, t_ns, now_ns);
		return;
	}

	spin_lock_irqsave(&ctx->lock, flags);
	if (!ctx->online) {
		spin_unlock_irqrestore(&ctx->lock, flags);
		return;
	}

	switch (type) {
	case SYNC_TYPE_START:
		if (ctx->state != SYNC_STATE_IDLE && !seq_is_newer(seq, ctx->seq))
			break;

		ctx->seq = seq;
		ctx->t_start_ns = t_ns;
		ctx->stop_valid = false;
		ctx->t_end_ns = 0;
		ctx->state = SYNC_STATE_ARMED;
		applied = true;
		break;
	case SYNC_TYPE_END:
		if (ctx->state == SYNC_STATE_IDLE || seq != ctx->seq)
			break;

		ctx->t_end_ns = t_ns;
		ctx->stop_valid = true;
		ctx->state = SYNC_STATE_STOPPING;
		applied = true;
		break;
	}
	spin_unlock_irqrestore(&ctx->lock, flags);

	if (!applied)
		return;

	wake_up_interruptible(&ctx->wq);
	wake_up_process(ctx->thread);
}

static void sync_build_pkt(struct sync_pkt *pkt, u8 type, u32 seq, s64 t_ns)
{
	memset(pkt, 0, sizeof(*pkt));
	put_unaligned_be32(SYNC_MAGIC_U32, &pkt->magic);
	pkt->version = SYNC_VERSION;
	pkt->type = type;
	put_unaligned_be32(seq, &pkt->seq);
	put_unaligned_be64((u64)t_ns, &pkt->t_ns);
	put_unaligned_be32(sync_crc32c(pkt, offsetof(struct sync_pkt, checksum)),
			   &pkt->checksum);
}

static int sync_tx_sock_setup(struct sync_ctx *ctx)
{
	struct socket *sock;
	int one = 1;
	int ret;
	const char *dst_list;
	char *list;
	char *cursor;
	char *token;

	ret = sock_create_kern(&init_net, AF_INET, SOCK_DGRAM, IPPROTO_UDP, &sock);
	if (ret) {
		dev_err(ctx->dev, "create UDP socket failed: %d\n", ret);
		return ret;
	}

	ret = sock_setsockopt(sock, SOL_SOCKET, SO_BROADCAST,
			      KERNEL_SOCKPTR(&one), sizeof(one));
	if (ret) {
		dev_err(ctx->dev, "enable broadcast failed: %d\n", ret);
		goto err_release;
	}

	if (tx_bind_ifname && tx_bind_ifname[0]) {
		ret = sock_setsockopt(sock, SOL_SOCKET, SO_BINDTODEVICE,
				      KERNEL_SOCKPTR(tx_bind_ifname),
				      strlen(tx_bind_ifname) + 1);
		if (ret) {
			dev_err(ctx->dev, "bind to interface %s failed: %d\n",
				tx_bind_ifname, ret);
			goto err_release;
		}
	}

	dst_list = tx_dst_ipv4_list;
	list = kstrdup(dst_list, GFP_KERNEL);
	if (!list) {
		ret = -ENOMEM;
		dev_err(ctx->dev, "duplicate destination list failed\n");
		goto err_release;
	}

	ctx->tx_dst_count = 0;
	cursor = list;
	while ((token = strsep(&cursor, ",")) != NULL) {
		__be32 dst_addr;

		if (!token[0])
			continue;
		if (ctx->tx_dst_count >= SYNC_MAX_TX_DST) {
			ret = -E2BIG;
			dev_err(ctx->dev, "too many TX destinations (max %u)\n",
				SYNC_MAX_TX_DST);
			goto err_free_list;
		}
		if (!in4_pton(token, -1, (u8 *)&dst_addr, -1, NULL)) {
			ret = -EINVAL;
			dev_err(ctx->dev, "invalid TX destination IPv4 address: %s\n",
				token);
			goto err_free_list;
		}

		memset(&ctx->tx_dst[ctx->tx_dst_count], 0,
		       sizeof(ctx->tx_dst[ctx->tx_dst_count]));
		ctx->tx_dst[ctx->tx_dst_count].sin_family = AF_INET;
		ctx->tx_dst[ctx->tx_dst_count].sin_port = htons(sync_udp_port);
		ctx->tx_dst[ctx->tx_dst_count].sin_addr.s_addr = dst_addr;
		ctx->tx_dst_count++;
	}
	kfree(list);
	if (!ctx->tx_dst_count) {
		ret = -EINVAL;
		dev_err(ctx->dev, "no valid TX destination configured\n");
		goto err_release;
	}

	ctx->tx_sock = sock;

	return 0;

err_free_list:
	kfree(list);
err_release:
	sock_release(sock);

	return ret;
}

static void sync_tx_sock_release(struct sync_ctx *ctx)
{
	if (!ctx->tx_sock)
		return;

	sock_release(ctx->tx_sock);
	ctx->tx_sock = NULL;
}

/*
 * Send one round to the destinations still pending delivery. Destinations
 * that accept the packet leave the pending set and are skipped on retries.
 */
static int sync_tx_send_pending(struct sync_ctx *ctx, const void *buf,
				size_t len, u32 *pending)
{
	struct msghdr msg = { };
	struct kvec iov;
	unsigned int i;
	int ret;
	int last_err = -ENOTCONN;
	u32 failed = 0;

	if (!ctx->tx_sock || !ctx->tx_dst_count)
		return -ENOTCONN;

	iov.iov_base = (void *)buf;
	iov.iov_len = len;

	for (i = 0; i < ctx->tx_dst_count; i++) {
		if (!(*pending & BIT(i)))
			continue;

		msg.msg_name = &ctx->tx_dst[i];
		msg.msg_namelen = sizeof(ctx->tx_dst[i]);
		ret = kernel_sendmsg(ctx->tx_sock, &msg, &iov, 1, len);
		if (ret == len)
			continue;

		if (ret >= 0) {
			dev_err(ctx->dev, "partial send to %pI4: %d/%zu\n",
				&ctx->tx_dst[i].sin_addr.s_addr, ret, len);
			ret = -EMSGSIZE;
		} else {
			dev_err(ctx->dev, "send to %pI4 failed: %d\n",
				&ctx->tx_dst[i].sin_addr.s_addr, ret);
		}

		failed |= BIT(i);
		last_err = ret;
	}

	*pending = failed;
	return failed ? last_err : 0;
}

static int sync_tx_send_repeated(struct sync_ctx *ctx, const void *buf,
				 size_t len)
{
	unsigned int i;
	unsigned int repeat = max_t(unsigned int, READ_ONCE(tx_repeat), 1);
	unsigned int interval = READ_ONCE(tx_repeat_interval_ms);
	int ret = -ENOTCONN;
	u32 pending = 0;

	if (!ctx->tx_sock || !ctx->tx_dst_count)
		return -ENOTCONN;

	for (i = 0; i < ctx->tx_dst_count; i++)
		pending |= BIT(i);

	for (i = 0; i < repeat; i++) {
		ret = sync_tx_send_pending(ctx, buf, len, &pending);
		if (!pending)
			return 0;

		if (i + 1 < repeat && interval)
			msleep(min_t(unsigned int, interval, 1000));
	}

	dev_err(ctx->dev, "failed to send sync packet to %u destination(s): %d\n",
		hweight32(pending), ret);

	return ret;
}

static int sync_master_send_start(struct sync_ctx *ctx)
{
	struct sync_pkt pkt;
	u32 seq;
	s64 now_ns;
	s64 t_start_ns;
	int ret;

	if (!tx_master_enable)
		return -EACCES;

	now_ns = ktime_get_clocktai_ns();

	t_start_ns = now_ns + (s64)tx_start_delay_ms * NSEC_PER_MSEC;

	seq = READ_ONCE(ctx->tx_last_seq) + 1;
	sync_build_pkt(&pkt, SYNC_TYPE_START, seq, t_start_ns);

	ret = sync_tx_send_repeated(ctx, &pkt, sizeof(pkt));
	if (ret)
		return ret;

	WRITE_ONCE(ctx->tx_last_seq, seq);

	/* Arm local state machine so TX master can run sampler without RX loopback. */
	sync_apply(ctx, &pkt);

	return 0;
}

static int sync_master_send_end(struct sync_ctx *ctx)
{
	struct sync_pkt pkt;
	u32 seq;
	s64 now_ns;
	s64 t_end_ns;
	int ret;

	if (!tx_master_enable)
		return -EACCES;

	now_ns = ktime_get_clocktai_ns();

	t_end_ns = now_ns + (s64)tx_end_delay_ms * NSEC_PER_MSEC;

	seq = READ_ONCE(ctx->tx_last_seq);
	sync_build_pkt(&pkt, SYNC_TYPE_END, seq, t_end_ns);

	ret = sync_tx_send_repeated(ctx, &pkt, sizeof(pkt));
	if (ret)
		return ret;

	/* Arm local state machine so TX master can run sampler without RX loopback. */
	sync_apply(ctx, &pkt);

	return 0;
}

static int sync_tx_send_start_set(const char *val, const struct kernel_param *kp)
{
	int trigger;
	int ret;

	(void)kp;
	if (kstrtoint(val, 0, &trigger))
		return -EINVAL;
	if (!trigger)
		return 0;

	mutex_lock(&g_mutex_lock);
	if (!g_ctx)
		ret = -ENODEV;
	else
		ret = sync_master_send_start(g_ctx);
	mutex_unlock(&g_mutex_lock);

	return ret;
}

static int sync_tx_send_end_set(const char *val, const struct kernel_param *kp)
{
	int trigger;
	int ret;

	(void)kp;
	if (kstrtoint(val, 0, &trigger))
		return -EINVAL;
	if (!trigger)
		return 0;

	mutex_lock(&g_mutex_lock);
	if (!g_ctx)
		ret = -ENODEV;
	else
		ret = sync_master_send_end(g_ctx);
	mutex_unlock(&g_mutex_lock);

	return ret;
}

static const struct kernel_param_ops sync_tx_send_start_ops = {
	.set = sync_tx_send_start_set,
	.get = param_get_int,
};

static const struct kernel_param_ops sync_tx_send_end_ops = {
	.set = sync_tx_send_end_set,
	.get = param_get_int,
};

module_param_cb(tx_send_start, &sync_tx_send_start_ops, &tx_send_start_trig, 0600);
MODULE_PARM_DESC(tx_send_start, "Write non-zero to send one sync_start alignment packet");

module_param_cb(tx_send_end, &sync_tx_send_end_ops, &tx_send_end_trig, 0600);
MODULE_PARM_DESC(tx_send_end, "Write non-zero to send one sync_end alignment packet");

static unsigned int sync_nf_rx(void *priv, struct sk_buff *skb,
			       const struct nf_hook_state *state)
{
	const struct iphdr *iph;
	struct udphdr udph;
	unsigned int nh_off;
	unsigned int ip_hlen;
	unsigned int udp_off;
	unsigned int payload_off;
	u16 payload_len;
	struct sync_ctx *ctx;
	struct sync_pkt pkt;

	ctx = (struct sync_ctx *)priv;

	if (!skb)
		return NF_ACCEPT;

	nh_off = skb_network_offset(skb);
	if (!pskb_may_pull(skb, nh_off + sizeof(struct iphdr)))
		return NF_ACCEPT;

	iph = ip_hdr(skb);
	if (!iph || iph->version != 4 || iph->protocol != IPPROTO_UDP)
		return NF_ACCEPT;

	ip_hlen = iph->ihl * 4;
	if (ip_hlen < sizeof(struct iphdr))
		return NF_ACCEPT;

	udp_off = nh_off + ip_hlen;
	if (!pskb_may_pull(skb, udp_off + sizeof(struct udphdr)))
		return NF_ACCEPT;

	if (skb_copy_bits(skb, udp_off, &udph, sizeof(udph)) < 0)
		return NF_ACCEPT;

	if (ntohs(udph.dest) != sync_udp_port)
		return NF_ACCEPT;

	if (ntohs(udph.len) < sizeof(struct udphdr))
		return NF_ACCEPT;

	payload_len = ntohs(udph.len) - sizeof(struct udphdr);
	payload_off = udp_off + sizeof(struct udphdr);
	if (payload_len != sizeof(pkt))
		return NF_ACCEPT;

	if (skb_copy_bits(skb, payload_off, &pkt, sizeof(pkt)) < 0)
		return NF_ACCEPT;

	if (sync_validate_pkt(&pkt))
		return NF_ACCEPT;

	sync_apply(ctx, &pkt);

	return NF_ACCEPT;
}

static int sync_rt_thread(void *arg)
{
	struct sync_ctx *ctx = arg;

	while (!kthread_should_stop()) {
		unsigned long flags;
		enum sync_state state;
		u32 seq;
		s64 t_start_ns;
		s64 t_end_ns;
		bool stop_valid;
		bool do_enable = false;
		bool do_disable = false;

		if (READ_ONCE(ctx->state) == SYNC_STATE_IDLE) {
			wait_event_interruptible(ctx->wq, kthread_should_stop() ||
			READ_ONCE(ctx->state) != SYNC_STATE_IDLE);
			continue;
		}

		if (READ_ONCE(ctx->state) == SYNC_STATE_RUNNING) {
			wait_event_interruptible(ctx->wq, kthread_should_stop() ||
						 READ_ONCE(ctx->state) != SYNC_STATE_RUNNING);
			continue;
		}

		spin_lock_irqsave(&ctx->lock, flags);
		state = ctx->state;
		seq = ctx->seq;
		t_start_ns = ctx->t_start_ns;
		t_end_ns = ctx->t_end_ns;
		stop_valid = ctx->stop_valid;
		spin_unlock_irqrestore(&ctx->lock, flags);

		if (state == SYNC_STATE_IDLE)
			continue;

		if (state == SYNC_STATE_ARMED &&
		    !sync_sleep_abs_tai_ns(t_start_ns)) {
			spin_lock_irqsave(&ctx->lock, flags);
			if (ctx->state == SYNC_STATE_ARMED && ctx->seq == seq) {
				do_enable = true;
				ctx->state = SYNC_STATE_RUNNING;
			}
			spin_unlock_irqrestore(&ctx->lock, flags);
			if (do_enable) {
				pwm_enable(ctx->pwm);
				dev_info(ctx->dev, "PWM enabled at t_now=%lld, t_start=%lld\n",
					 ktime_get_clocktai_ns(), t_start_ns);
			}
			continue;
		} else if (state == SYNC_STATE_ARMED) {
			continue;
		}

		if (state == SYNC_STATE_STOPPING && stop_valid &&
		    (t_end_ns <= ktime_get_clocktai_ns() ||
		     !sync_sleep_abs_tai_ns(t_end_ns))) {
			spin_lock_irqsave(&ctx->lock, flags);
			if (ctx->state == SYNC_STATE_STOPPING && ctx->seq == seq) {
				do_disable = true;
				sync_set_idle_locked(ctx);
			}
			spin_unlock_irqrestore(&ctx->lock, flags);
			if (do_disable) {
				pwm_disable(ctx->pwm);
				dev_info(ctx->dev, "PWM disabled at t_now=%lld, t_end=%lld\n",
					 ktime_get_clocktai_ns(), t_end_ns);
			}
			continue;
		}
	}

	return 0;
}

static int pwm_config_init(struct pwm_device *pwm, struct sync_ctx *ctx)
{
	struct pwm_args pargs;
	int ret;

	pwm_get_args(pwm, &pargs);

	ret = pwm_config(pwm, pwm_duty_ns, pargs.period);
	if (ret) {
		dev_err(ctx->dev, "failed to configure pwm: %d\n", ret);
		return ret;
	}

	dev_info(ctx->dev, "PWM configured, period %u ns, duty cycle %u ns\n",
		(u32)pargs.period, pwm_duty_ns);

	return 0;
}

static int rk_net_sync_probe(struct platform_device *pdev)
{
	struct sync_ctx *ctx;
	unsigned long flags;
	int ret;

	guard(mutex)(&g_mutex_lock);

	if (g_ctx)
		return -EBUSY;

	ctx = devm_kzalloc(&pdev->dev, sizeof(*ctx), GFP_KERNEL);
	if (!ctx)
		return -ENOMEM;

	ctx->dev = &pdev->dev;
	platform_set_drvdata(pdev, ctx);

	ctx->pwm = devm_pwm_get(&pdev->dev, NULL);
	if (IS_ERR(ctx->pwm)) {
		dev_err(ctx->dev, "failed to get pwm: %ld\n", PTR_ERR(ctx->pwm));
		return PTR_ERR(ctx->pwm);
	}

	ret = pwm_config_init(ctx->pwm, ctx);
	if (ret)
		goto pwm_deinit;

	spin_lock_init(&ctx->lock);
	init_waitqueue_head(&ctx->wq);
	ctx->state = SYNC_STATE_IDLE;
	ctx->online = false;

	ctx->thread = kthread_create(sync_rt_thread, ctx, "sync_rt_sampler");
	if (IS_ERR(ctx->thread)) {
		ret = PTR_ERR(ctx->thread);
		dev_err(ctx->dev, "failed to create sync thread: %d\n", ret);
		goto pwm_deinit;
	}

	sched_set_fifo(ctx->thread);

	if (rt_bind_cpu >= 0)
		kthread_bind(ctx->thread, rt_bind_cpu);

	ctx->nf_hook.hook = sync_nf_rx;
	ctx->nf_hook.priv = ctx;
	ctx->nf_hook.pf = NFPROTO_IPV4;
	ctx->nf_hook.hooknum = NF_INET_PRE_ROUTING;
	ctx->nf_hook.priority = NF_IP_PRI_FIRST;

	ret = nf_register_net_hook(&init_net, &ctx->nf_hook);
	if (ret) {
		dev_err(ctx->dev, "failed to register netfilter hook: %d\n", ret);
		goto stop_thread;
	}

	if (tx_master_enable) {
		ret = sync_tx_sock_setup(ctx);
		if (ret)
			goto nethook_unregister;
	}

	spin_lock_irqsave(&ctx->lock, flags);
	WRITE_ONCE(ctx->online, true);
	spin_unlock_irqrestore(&ctx->lock, flags);

	g_ctx = ctx;

	return 0;

nethook_unregister:
	nf_unregister_net_hook(&init_net, &ctx->nf_hook);
	synchronize_rcu();
stop_thread:
	kthread_stop(ctx->thread);
	ctx->thread = NULL;
pwm_deinit:
	pwm_disable(ctx->pwm);
	ctx->pwm = NULL;

	return ret;
}

static int rk_net_sync_remove(struct platform_device *pdev)
{
	struct sync_ctx *ctx = platform_get_drvdata(pdev);
	unsigned long flags;

	guard(mutex)(&g_mutex_lock);

	nf_unregister_net_hook(&init_net, &ctx->nf_hook);
	synchronize_rcu();

	spin_lock_irqsave(&ctx->lock, flags);
	WRITE_ONCE(ctx->online, false);
	sync_set_idle_locked(ctx);
	spin_unlock_irqrestore(&ctx->lock, flags);

	wake_up_interruptible(&ctx->wq);
	kthread_stop(ctx->thread);

	sync_tx_sock_release(ctx);

	if (ctx->pwm) {
		pwm_disable(ctx->pwm);
		ctx->pwm = NULL;
	}

	if (ctx == g_ctx)
		g_ctx = NULL;

	return 0;
}

static const struct of_device_id rk_net_sync_of_match[] = {
	{ .compatible = "rockchip,rk-multisensor-net-sync" },
	{ }
};
MODULE_DEVICE_TABLE(of, rk_net_sync_of_match);

static struct platform_driver rk_net_sync_driver = {
	.probe  = rk_net_sync_probe,
	.remove = rk_net_sync_remove,
	.driver = {
		.name = "rk_net_sync",
		.of_match_table = rk_net_sync_of_match,
	},
};

static int __init rk_net_sync_init(void)
{
	int ret;

	ret = platform_driver_register(&rk_net_sync_driver);
	if (ret)
		return ret;

	pr_info("rk_net_sync: loaded (udp_port=%u, guard_ms=%u, master_tx=%d)\n",
		sync_udp_port, start_guard_ms, tx_master_enable);

	return 0;
}

static void __exit rk_net_sync_exit(void)
{
	platform_driver_unregister(&rk_net_sync_driver);

	pr_info("rk_net_sync: unloaded\n");
}

module_init(rk_net_sync_init);
module_exit(rk_net_sync_exit);

MODULE_DESCRIPTION("Rockchip time sync Ctrl/TX/RX based on UDP packets");
MODULE_AUTHOR("Rockchip");
MODULE_LICENSE("GPL");
