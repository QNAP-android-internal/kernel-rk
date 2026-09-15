// SPDX-License-Identifier: GPL-2.0
/*
 * Copyright (c) 2020-2024 Rockchip Electronics Co., Ltd.
 *
 * Author: Zorro Liu <zorro.liu@rock-chips.com>
 */

	.text
	.file	"ebc_dev_y8.c"

	.section	.initcall6s.init,"a",@progbits
__initcall__kmod_rkebc__535_5227_ebc_init6s:
.Ltmp0:
	.word	ebc_init-.Ltmp0
	.text



	.section	.exit.text,"ax",@progbits
	.p2align	2
	.type	ebc_exit,@function
ebc_exit:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	adrp	x0, ebc_driver
	mov	x29, sp
	add	x0, x0, :lo12:ebc_driver
	bl	platform_driver_unregister
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end0:
	.size	ebc_exit, .Lfunc_end0-ebc_exit

	.section	.init.text,"ax",@progbits
	.p2align	2
	.type	ebc_init,@function
ebc_init:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	adrp	x0, ebc_driver
	mov	x1, xzr
	add	x0, x0, :lo12:ebc_driver
	mov	x29, sp
	bl	__platform_driver_register
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end1:
	.size	ebc_init, .Lfunc_end1-ebc_init

	.text
	.p2align	2
	.type	ebc_probe,@function
ebc_probe:
	sub	sp, sp, #224
	str	x30, [x18], #8
	stp	x29, x30, [sp, #128]
	adrp	x1, .L.str.1
	stp	x28, x27, [sp, #144]
	adrp	x2, .L.str.2
	stp	x26, x25, [sp, #160]
	add	x29, sp, #128
	stp	x24, x23, [sp, #176]
	add	x1, x1, :lo12:.L.str.1
	stp	x22, x21, [sp, #192]
	add	x2, x2, :lo12:.L.str.2
	stp	x20, x19, [sp, #208]
	mrs	x8, SP_EL0
	add	x19, x0, #16
	mov	x20, x0
	ldr	x8, [x8, #1584]
	mov	x0, x19
	stur	x8, [x29, #-8]
	str	xzr, [sp, #32]
	str	wzr, [sp, #28]
	str	xzr, [sp, #16]
	bl	_dev_info
	mov	x0, x19
	mov	w1, #35024
	mov	w2, #3520
	bl	devm_kmalloc
	cbz	x0, .LBB2_6
	adrp	x8, global_ebc
	adrp	x1, .L.str.3
	mov	x21, x0
	str	x19, [x0]
	add	x1, x1, :lo12:.L.str.3
	add	x5, sp, #40
	str	x0, [x8, :lo12:global_ebc]
	ldr	x0, [x20, #672]
	mov	x2, xzr
	mov	w3, wzr
	mov	w4, wzr
	stp	xzr, xzr, [sp, #104]
	stp	xzr, xzr, [sp, #88]
	stp	xzr, xzr, [sp, #72]
	stp	xzr, xzr, [sp, #56]
	stp	xzr, xzr, [sp, #40]
	bl	__of_parse_phandle_with_args
	cbnz	w0, .LBB2_9
	ldr	x0, [sp, #40]
	cbz	x0, .LBB2_9
	bl	of_find_device_by_node
	cbz	x0, .LBB2_5
	ldr	x8, [x0, #136]
	str	x8, [x21, #8]
	cbnz	x8, .LBB2_11
.LBB2_5:
	mov	w24, #-517
	b	.LBB2_7
.LBB2_6:
	mov	w24, #-12
.LBB2_7:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB2_95
	mov	w0, w24
	ldp	x20, x19, [sp, #208]
	ldp	x22, x21, [sp, #192]
	ldp	x24, x23, [sp, #176]
	ldp	x26, x25, [sp, #160]
	ldp	x28, x27, [sp, #144]
	ldp	x29, x30, [sp, #128]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #224
	ret
.LBB2_9:
	adrp	x1, .L.str.4
	add	x1, x1, :lo12:.L.str.4
.LBB2_10:
	mov	x0, x19
	bl	_dev_err
	mov	w24, #-19
	b	.LBB2_7
.LBB2_11:
	adrp	x9, frame_done_callback
	adrp	x1, .L.str.5
	add	x9, x9, :lo12:frame_done_callback
	add	x1, x1, :lo12:.L.str.5
	mov	x0, x19
	str	x9, [x8, #240]
	bl	nvmem_cell_get
	cmn	x0, #4095
	b.lo	.LBB2_13
	adrp	x1, .L.str.6
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.6
	b	.LBB2_25
.LBB2_13:
	add	x1, sp, #16
	mov	x23, x0
	bl	nvmem_cell_read
	mov	x22, x0
	mov	x0, x23
	bl	nvmem_cell_put
	cmn	x22, #4095
	b.lo	.LBB2_15
	adrp	x1, .L.str.7
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.7
	b	.LBB2_25
.LBB2_15:
	ldrb	w8, [x22]
	cmp	w8, #51
	b.eq	.LBB2_20
	cmp	w8, #53
	b.ne	.LBB2_24
	ldrb	w9, [x22, #1]
	sub	w8, w9, #102
	cmp	w8, #16
	b.hi	.LBB2_22
	adrp	x9, .LJTI2_0
	mov	w23, #3566
	add	x9, x9, :lo12:.LJTI2_0
	adr	x10, .LBB2_19
	ldrb	w11, [x9, x8]
	add	x10, x10, x11, lsl #2
	br	x10
.LBB2_19:
	mov	w23, #3572
	b	.LBB2_29
.LBB2_20:
	ldrb	w8, [x22, #1]
	mov	w23, #3326
	cmp	w8, #38
	b.eq	.LBB2_29
	cmp	w8, #48
	b.eq	.LBB2_29
	b	.LBB2_24
.LBB2_22:
	cmp	w9, #6
	b.ne	.LBB2_24
	mov	w23, #3506
	b	.LBB2_29
.LBB2_24:
	mov	x0, x22
	bl	kfree
	adrp	x1, .L.str.8
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.8
.LBB2_25:
	bl	_dev_err
	ldr	x0, [x21, #8]
	ldr	x8, [x0, #264]
	blr	x8
	cmp	w0, #4
	b.hi	.LBB2_27
	adrp	x8, .Lswitch.table.ebc_probe.268
	add	x8, x8, :lo12:.Lswitch.table.ebc_probe.268
	ldr	w23, [x8, w0, sxtw #2]
	b	.LBB2_30
.LBB2_27:
	mov	w23, #-1
	b	.LBB2_30
.LBB2_28:
	mov	w23, #3576
.LBB2_29:
	mov	x0, x22
	bl	kfree
.LBB2_30:
	adrp	x1, .L.str.9
	ldr	x0, [x20, #672]
	add	x1, x1, :lo12:.L.str.9
	add	x2, sp, #28
	bl	of_get_property
	ldr	w8, [sp, #28]
	asr	w9, w8, #2
	cmp	w8, #3
	str	w9, [sp, #28]
	b.hi	.LBB2_32
	adrp	x1, .L.str.10
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.10
	bl	_dev_err
	mov	w24, #-22
	b	.LBB2_7
.LBB2_32:
	cmp	w8, #4
	b.lt	.LBB2_86
	adrp	x25, .L.str.14
	adrp	x27, .L.str.16
	mov	x22, x0
	mov	x24, xzr
	mov	w26, wzr
	add	x25, x25, :lo12:.L.str.14
	add	x27, x27, :lo12:.L.str.16
	str	w23, [sp, #12]
	b	.LBB2_37
.LBB2_34:
	adrp	x1, .L.str.15
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.15
.LBB2_35:
	bl	_dev_warn
.LBB2_36:
	ldr	w8, [sp, #28]
	add	x24, x24, #1
	cmp	w24, w8
	b.ge	.LBB2_49
.LBB2_37:
	ldr	w8, [x22, x24, lsl #2]
	rev	w0, w8
	bl	of_find_node_by_phandle
	cbz	x0, .LBB2_46
	bl	of_find_i2c_device_by_node
	cbz	x0, .LBB2_47
	mov	x23, x0
	ldr	x8, [x0, #152]
	str	x8, [x21, #16]
	cbnz	x8, .LBB2_48
	add	x28, x23, #32
	mov	x1, x25
	mov	x0, x28
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #24]
	b.hs	.LBB2_34
	add	x2, sp, #32
	mov	x0, x28
	mov	x1, x27
	bl	device_property_read_string
	cbnz	w0, .LBB2_44
	ldr	x0, [sp, #32]
	bl	thermal_zone_get_zone_by_name
	cmn	x0, #4095
	str	x0, [x21, #104]
	b.hs	.LBB2_45
	mov	w26, #1
	b	.LBB2_36
.LBB2_44:
	adrp	x1, .L.str.17
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.17
	b	.LBB2_35
.LBB2_45:
	adrp	x1, .L.str.18
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.18
	bl	_dev_err
	b	.LBB2_36
.LBB2_46:
	adrp	x1, .L.str.11
	add	x1, x1, :lo12:.L.str.11
	b	.LBB2_10
.LBB2_47:
	adrp	x1, .L.str.12
	add	x1, x1, :lo12:.L.str.12
	b	.LBB2_10
.LBB2_48:
	adrp	x1, .L.str.13
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.13
	mov	w2, w24
	bl	_dev_info
	ldr	w8, [sp, #12]
	b	.LBB2_50
.LBB2_49:
	ldr	w8, [sp, #12]
	tbz	w26, #0, .LBB2_86
.LBB2_50:
	cmp	w8, #3326
	str	x19, [x21, #304]
	str	w8, [x21, #2092]
	str	wzr, [x21, #2100]
	b.eq	.LBB2_53
	cmp	w8, #3506
	b.eq	.LBB2_53
	adrp	x1, .L.str.20
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.20
	bl	device_property_present
	tbz	w0, #0, .LBB2_54
.LBB2_53:
	mov	w8, #1
	str	w8, [x21, #2100]
.LBB2_54:
	mov	x22, x21
	adrp	x1, .L.str.21
	add	x1, x1, :lo12:.L.str.21
	mov	x0, x19
	str	x19, [x22, #112]!
	ldp	x8, x9, [x22, #-104]
	stp	x8, x9, [x22, #8]
	bl	device_property_present
	tbz	w0, #0, .LBB2_56
	mov	w8, #3576
	str	w8, [x21, #2096]
.LBB2_56:
	adrp	x1, .L.str.22
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.22
	bl	device_property_present
	tbz	w0, #0, .LBB2_58
	mov	w8, #1
	str	w8, [x21, #2084]
.LBB2_58:
	mov	x0, x21
	bl	ebc_panel_probe
	cbnz	w0, .LBB2_87
	ldp	w9, w8, [x21, #188]
	ldr	w10, [x21, #2100]
	str	w8, [x21, #512]
	str	w9, [x21, #516]
	cbz	w10, .LBB2_62
	ldr	w8, [x21, #272]
	cbnz	w8, .LBB2_88
	ldr	w8, [x21, #280]
	cbnz	w8, .LBB2_88
.LBB2_62:
	ldr	w8, [x21, #264]
	cmp	w8, #230
	b.ne	.LBB2_82
	ldr	w8, [x21, #272]
	cbnz	w8, .LBB2_89
	ldr	w8, [x21, #280]
	cbnz	w8, .LBB2_89
	add	x23, x23, #32
	adrp	x1, .L.str.26
	add	x1, x1, :lo12:.L.str.26
	mov	x0, x23
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #32]
	b.lo	.LBB2_67
	adrp	x1, .L.str.27
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.27
	bl	_dev_warn
.LBB2_67:
	adrp	x1, .L.str.28
	mov	x0, x23
	add	x1, x1, :lo12:.L.str.28
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #40]
	b.lo	.LBB2_69
	adrp	x1, .L.str.29
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.29
	bl	_dev_warn
.LBB2_69:
	adrp	x1, .L.str.30
	mov	x0, x23
	add	x1, x1, :lo12:.L.str.30
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #48]
	b.lo	.LBB2_71
	adrp	x1, .L.str.31
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.31
	bl	_dev_warn
.LBB2_71:
	adrp	x1, .L.str.32
	mov	x0, x23
	add	x1, x1, :lo12:.L.str.32
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #56]
	b.lo	.LBB2_73
	adrp	x1, .L.str.33
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.33
	bl	_dev_warn
.LBB2_73:
	adrp	x1, .L.str.34
	mov	x0, x23
	add	x1, x1, :lo12:.L.str.34
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #64]
	b.lo	.LBB2_75
	adrp	x1, .L.str.35
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.35
	bl	_dev_warn
.LBB2_75:
	adrp	x1, .L.str.36
	mov	x0, x23
	add	x1, x1, :lo12:.L.str.36
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #72]
	b.lo	.LBB2_77
	adrp	x1, .L.str.37
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.37
	bl	_dev_warn
.LBB2_77:
	adrp	x1, .L.str.38
	mov	x0, x23
	add	x1, x1, :lo12:.L.str.38
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #80]
	b.lo	.LBB2_79
	adrp	x1, .L.str.39
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.39
	bl	_dev_warn
.LBB2_79:
	adrp	x1, .L.str.40
	mov	x0, x23
	add	x1, x1, :lo12:.L.str.40
	bl	devm_regulator_get
	cmn	x0, #4095
	str	x0, [x21, #88]
	b.lo	.LBB2_81
	adrp	x1, .L.str.41
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.41
	bl	_dev_warn
.LBB2_81:
	ldr	x8, [x21, #24]
	str	x8, [x21, #96]
.LBB2_82:
	add	x23, x21, #304
	mov	x0, x23
	bl	ebc_lut_table_init
	cbnz	w0, .LBB2_91
	mov	x0, x21
	bl	ebc_ability_init
	mov	x0, x21
	bl	ebc_buffer_manage_init
	cbnz	w0, .LBB2_92
	adrp	x8, nr_cpu_ids
	adrp	x0, __cpu_possible_mask
	add	x0, x0, :lo12:__cpu_possible_mask
	ldr	w1, [x8, :lo12:nr_cpu_ids]
	bl	__bitmap_weight
	str	w0, [x21, #2080]
	mov	x0, x23
	bl	ebc_task_init
	mov	w24, w0
	cbnz	w0, .LBB2_93
	mov	x0, x23
	bl	ebc_other_init
	mov	x0, x21
	mov	x1, x22
	bl	ebc_logo_init
	mov	x0, x23
	str	x21, [x20, #136]
	bl	ebc_sysfs_init
	adrp	x1, .L.str.45
	adrp	x2, .L.str.2
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.45
	add	x2, x2, :lo12:.L.str.2
	bl	_dev_info
	b	.LBB2_7
.LBB2_86:
	adrp	x1, .L.str.19
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.19
	bl	_dev_err
	b	.LBB2_5
.LBB2_87:
	mov	w24, w0
	adrp	x1, .L.str.23
	add	x1, x1, :lo12:.L.str.23
	mov	x0, x19
	mov	w2, w24
	bl	_dev_err
	b	.LBB2_7
.LBB2_88:
	adrp	x1, .L.str.24
	add	x1, x1, :lo12:.L.str.24
	b	.LBB2_90
.LBB2_89:
	adrp	x1, .L.str.25
	add	x1, x1, :lo12:.L.str.25
.LBB2_90:
	mov	x0, x19
	bl	_dev_err
	mov	w24, wzr
	b	.LBB2_7
.LBB2_91:
	adrp	x1, .L.str.42
	mov	w24, w0
	add	x1, x1, :lo12:.L.str.42
	b	.LBB2_94
.LBB2_92:
	adrp	x1, .L.str.43
	mov	w24, w0
	add	x1, x1, :lo12:.L.str.43
	b	.LBB2_94
.LBB2_93:
	adrp	x1, .L.str.44
	add	x1, x1, :lo12:.L.str.44
.LBB2_94:
	mov	x0, x19
	bl	_dev_err
	b	.LBB2_7
.LBB2_95:
	bl	__stack_chk_fail
.Lfunc_end2:
	.size	ebc_probe, .Lfunc_end2-ebc_probe
	.section	.rodata,"a",@progbits
.LJTI2_0:
	.byte	(.LBB2_29-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_29-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_19-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_24-.LBB2_19)>>2
	.byte	(.LBB2_28-.LBB2_19)>>2

	.text
	.p2align	2
	.type	ebc_remove,@function
ebc_remove:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	adrp	x8, global_ebc
	adrp	x0, ebc_misc
	add	x0, x0, :lo12:ebc_misc
	str	x19, [sp, #16]
	mov	x29, sp
	ldr	x19, [x8, :lo12:global_ebc]
	bl	misc_deregister
	mov	x0, x19
	bl	ebc_buffer_manage_uninit
	ldr	x19, [sp, #16]
	mov	w0, wzr
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end3:
	.size	ebc_remove, .Lfunc_end3-ebc_remove

	.p2align	2
	.type	frame_done_callback,@function
frame_done_callback:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	stp	x20, x19, [sp, #32]
	adrp	x19, global_ebc
	mov	w8, #35010
	mov	w9, #35011
	mov	w10, #35012
	str	x21, [sp, #16]
	ldr	x20, [x19, :lo12:global_ebc]
	mov	x29, sp
	ldrb	w8, [x20, x8]
	ldrb	w9, [x20, x9]
	orr	w8, w9, w8
	tst	w8, #0xff
	strb	w8, [x20, x10]
	b.ne	.LBB4_2
	ldrb	w8, [x20, #2078]
	cbz	w8, .LBB4_4
.LBB4_2:
	ldr	w8, [x20, #2088]
	cmp	w8, #1
	b.gt	.LBB4_7
.LBB4_3:
	adrp	x0, ebc_flip_wq
	mov	w1, #1
	add	x0, x0, :lo12:ebc_flip_wq
	strb	wzr, [x20, #1864]
	bl	__wake_up_sync
	adrp	x8, ebc_task
	ldr	x0, [x8, :lo12:ebc_task]
	bl	wake_up_process
	ldp	x20, x19, [sp, #32]
	ldr	x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.LBB4_4:
	mov	w8, #34912
	add	x21, x20, x8
	ldrb	w8, [x21, #65]
	cbz	w8, .LBB4_8
	ldrb	w8, [x21, #92]
	cbz	w8, .LBB4_2
	ldrb	w8, [x21, #93]
	cbnz	w8, .LBB4_9
	b	.LBB4_2
.LBB4_7:
	ldr	w8, [x20, #184]
	mov	w9, #1
	adrp	x1, .L.str.46
	adrp	x2, .L.str.47
	ldr	x0, [x20, #304]
	add	x1, x1, :lo12:.L.str.46
	sub	w3, w9, w8
	add	x2, x2, :lo12:.L.str.47
	bl	_dev_info
	b	.LBB4_3
.LBB4_8:
	ldr	w8, [x21]
	cmp	w8, #1
	b.ge	.LBB4_2
.LBB4_9:
	mov	w8, #257
	mov	w9, #1
	ldrb	w10, [x20, #2076]
	str	wzr, [x21]
	strh	w8, [x21, #92]
	strb	w9, [x21, #94]
	cbnz	w10, .LBB4_2
	ldrb	w8, [x20, #2077]
	cbnz	w8, .LBB4_2
	ldr	x0, [x20, #8]
	mov	w1, wzr
	mov	w2, wzr
	ldr	x8, [x0, #248]
	blr	x8
	ldrb	w8, [x20, #1872]
	tbz	w8, #3, .LBB4_13
	ldrb	w8, [x21, #40]
	tbnz	w8, #1, .LBB4_2
.LBB4_13:
	ldr	x21, [x19, :lo12:global_ebc]
	ldr	x19, [x21, #312]
	bl	ebc_get_power_off_delay
	bl	__msecs_to_jiffies
	mov	x3, x0
	add	x2, x21, #320
	mov	w0, #8
	mov	x1, x19
	bl	queue_delayed_work_on
	b	.LBB4_2
.Lfunc_end4:
	.size	frame_done_callback, .Lfunc_end4-frame_done_callback

	.p2align	2
	.type	ebc_panel_probe,@function
ebc_panel_probe:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	mov	x2, x0
	stp	x20, x19, [sp, #32]
	adrp	x1, .L.str.48
	mov	x19, x0
	add	x1, x1, :lo12:.L.str.48
	mov	w3, #1
	ldr	x20, [x2], #188
	mov	x4, xzr
	stp	x22, x21, [sp, #16]
	mov	x29, sp
	ldr	x0, [x20, #656]
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	add	x21, x20, #656
	adrp	x1, .L.str.49
	add	x2, x19, #192
	add	x1, x1, :lo12:.L.str.49
	mov	w3, #1
	mov	x4, xzr
	ldr	x0, [x21]
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.50
	ldr	x0, [x21]
	add	x2, x19, #196
	add	x1, x1, :lo12:.L.str.50
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.51
	ldr	x0, [x21]
	add	x2, x19, #200
	add	x1, x1, :lo12:.L.str.51
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.52
	ldr	x0, [x21]
	add	x2, x19, #216
	add	x1, x1, :lo12:.L.str.52
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.53
	ldr	x0, [x21]
	add	x2, x19, #220
	add	x1, x1, :lo12:.L.str.53
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.54
	ldr	x0, [x21]
	add	x2, x19, #224
	add	x1, x1, :lo12:.L.str.54
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.55
	ldr	x0, [x21]
	add	x2, x19, #228
	add	x1, x1, :lo12:.L.str.55
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.56
	ldr	x0, [x21]
	add	x2, x19, #232
	add	x1, x1, :lo12:.L.str.56
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.57
	ldr	x0, [x21]
	add	x2, x19, #236
	add	x1, x1, :lo12:.L.str.57
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.58
	ldr	x0, [x21]
	add	x2, x19, #240
	add	x1, x1, :lo12:.L.str.58
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.59
	ldr	x0, [x21]
	add	x2, x19, #244
	add	x1, x1, :lo12:.L.str.59
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.60
	ldr	x0, [x21]
	add	x2, x19, #248
	add	x1, x1, :lo12:.L.str.60
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.61
	ldr	x0, [x21]
	add	x2, x19, #252
	add	x1, x1, :lo12:.L.str.61
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	adrp	x1, .L.str.62
	ldr	x0, [x21]
	add	x2, x19, #256
	add	x1, x1, :lo12:.L.str.62
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB5_40
	add	x20, x19, #260
	adrp	x1, .L.str.63
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.63
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_18
	adrp	x1, .L.str.64
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.64
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_18
	str	wzr, [x20]
.LBB5_18:
	add	x20, x19, #264
	adrp	x1, .L.str.65
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.65
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_20
	str	wzr, [x20]
.LBB5_20:
	add	x20, x19, #268
	adrp	x1, .L.str.66
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.66
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_22
	str	wzr, [x20]
.LBB5_22:
	add	x20, x19, #204
	adrp	x1, .L.str.67
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.67
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_24
	str	wzr, [x20]
.LBB5_24:
	add	x20, x19, #208
	adrp	x1, .L.str.68
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.68
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_26
	str	wzr, [x20]
.LBB5_26:
	add	x20, x19, #272
	adrp	x1, .L.str.69
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.69
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_28
	str	wzr, [x20]
.LBB5_28:
	add	x20, x19, #284
	adrp	x1, .L.str.70
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.70
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_30
	str	wzr, [x20]
.LBB5_30:
	add	x20, x19, #288
	adrp	x1, .L.str.71
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.71
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_32
	str	wzr, [x20]
.LBB5_32:
	add	x20, x19, #292
	adrp	x1, .L.str.72
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.72
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	mov	w22, #1
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_34
	str	w22, [x20]
.LBB5_34:
	add	x20, x19, #276
	adrp	x1, .L.str.73
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.73
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_36
	str	wzr, [x20]
.LBB5_36:
	add	x20, x19, #280
	adrp	x1, .L.str.74
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.74
	mov	x2, x20
	mov	w3, #1
	mov	x4, xzr
	mov	w22, #1
	bl	of_property_read_variable_u32_array
	tbz	w0, #31, .LBB5_38
	str	wzr, [x20]
.LBB5_38:
	adrp	x1, .L.str.75
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.75
	mov	x2, xzr
	bl	of_find_property
	cmp	x0, #0
	ldr	x8, [x19, #120]
	cset	w9, ne
	strb	w9, [x19, #296]
	str	wzr, [x8, #104]
	ldr	x8, [x19, #120]
	str	wzr, [x8, #116]
	ldr	w8, [x19, #264]
	cmp	w8, #230
	ldr	w8, [x19, #188]
	cinc	w9, w22, ne
	lsr	w8, w8, w9
	ldr	x9, [x19, #120]
	str	w8, [x9, #120]
	ldr	w8, [x19, #2100]
	cbz	w8, .LBB5_42
	ldp	w8, w9, [x19, #220]
	ldp	w10, w11, [x19, #228]
	mov	w0, wzr
	add	w8, w9, w8
	ldr	x9, [x19, #120]
	add	w8, w8, w10
	add	w8, w8, w11
	str	w8, [x9, #108]
	ldp	w8, w9, [x19, #244]
	ldp	w10, w11, [x19, #252]
	add	w8, w9, w8
	ldr	x9, [x19, #120]
	add	w8, w8, w10
	add	w8, w8, w11
	str	w8, [x9, #112]
	mov	w8, #4
	ldr	x9, [x19, #120]
	str	w8, [x9, #116]
	ldr	x8, [x19, #120]
	ldr	w9, [x8, #108]
	ldr	w10, [x8, #116]
	mul	w9, w10, w9
	str	w9, [x8, #120]
	ldp	w8, w9, [x19, #220]
	add	w8, w9, w8
	ldr	x9, [x19, #120]
	str	w8, [x9, #104]
	b	.LBB5_41
.LBB5_40:
	mov	w0, #-22
.LBB5_41:
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.LBB5_42:
	mov	w0, wzr
	b	.LBB5_41
.Lfunc_end5:
	.size	ebc_panel_probe, .Lfunc_end5-ebc_panel_probe

	.p2align	2
	.type	ebc_lut_table_init,@function
ebc_lut_table_init:
	sub	sp, sp, #208
	str	x30, [x18], #8
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	stp	x22, x21, [sp, #176]
	adrp	x1, .L.str.76
	stp	x20, x19, [sp, #192]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	x19, x0
	add	x1, x1, :lo12:.L.str.76
	add	x5, sp, #72
	mov	x2, xzr
	mov	w3, wzr
	stur	x8, [x29, #-8]
	add	x8, sp, #72
	ldr	x20, [x0]
	mov	w4, wzr
	stp	xzr, xzr, [sp, #56]
	stp	xzr, xzr, [sp, #40]
	ldr	x22, [x20, #656]
	stp	xzr, xzr, [sp, #24]
	stp	xzr, xzr, [sp, #8]
	str	wzr, [sp, #4]
	mov	x0, x22
	stp	xzr, xzr, [x8, #64]
	stp	xzr, xzr, [sp, #120]
	stp	xzr, xzr, [sp, #104]
	stp	xzr, xzr, [sp, #88]
	stp	xzr, xzr, [sp, #72]
	bl	__of_parse_phandle_with_args
	mov	w8, w0
	mov	w0, #-19
	cbnz	w8, .LBB6_9
	ldr	x21, [sp, #72]
	cbz	x21, .LBB6_9
	adrp	x1, .L.str.77
	add	x2, sp, #4
	add	x1, x1, :lo12:.L.str.77
	mov	x0, x22
	bl	of_get_property
	ldr	w1, [sp, #4]
	cmp	w1, #1
	b.lt	.LBB6_5
	bl	pvi_wf_add_custom_mode_table
	cbz	w0, .LBB6_5
	mov	w0, #-19
	b	.LBB6_9
.LBB6_5:
	add	x2, sp, #8
	mov	x0, x21
	mov	w1, wzr
	bl	of_address_to_resource
	cbnz	w0, .LBB6_9
	ldp	x1, x8, [sp, #8]
	mov	x0, x20
	mov	w3, #1
	str	x1, [x19, #1480]
	sub	x8, x8, x1
	add	x21, x8, #1
	sxtw	x2, w21
	str	w21, [x19, #1488]
	bl	devm_memremap
	str	x0, [x19, #1552]
	cbz	x0, .LBB6_11
	bl	epd_lut_from_mem_init
	tbnz	w0, #31, .LBB6_12
.LBB6_8:
	mov	w0, wzr
.LBB6_9:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB6_14
	ldp	x20, x19, [sp, #192]
	ldp	x22, x21, [sp, #176]
	ldp	x29, x30, [sp, #160]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #208
	ret
.LBB6_11:
	adrp	x1, .L.str.78
	adrp	x2, .L__func__.ebc_lut_table_init
	ldr	x0, [x19]
	add	x1, x1, :lo12:.L.str.78
	add	x2, x2, :lo12:.L__func__.ebc_lut_table_init
	mov	w3, #4346
	bl	_dev_err
	mov	w0, #-12
	b	.LBB6_9
.LBB6_12:
	adrp	x1, .L.str.79
	ldr	x0, [x19]
	add	x1, x1, :lo12:.L.str.79
	bl	_dev_err
	ldr	x0, [x19]
	mov	w2, w21
	ldr	x1, [x19, #1552]
	bl	epd_lut_from_file_init
	tbz	w0, #31, .LBB6_8
	adrp	x1, .L.str.80
	ldr	x0, [x19]
	add	x1, x1, :lo12:.L.str.80
	bl	_dev_err
	mov	w0, #-1
	b	.LBB6_9
.LBB6_14:
	bl	__stack_chk_fail
.Lfunc_end6:
	.size	ebc_lut_table_init, .Lfunc_end6-ebc_lut_table_init

	.p2align	2
	.type	ebc_ability_init,@function
ebc_ability_init:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	stp	x20, x19, [sp, #16]
	ldr	x20, [x0]
	mov	x29, sp
	mov	x19, x0
	bl	epd_lut_get_wf_bit
	ldr	w8, [x19, #2092]
	cmp	w0, #32
	cset	w9, eq
	mov	w10, #257
	cmp	w8, #3572
	strb	w9, [x19, #2106]
	strh	w10, [x19, #2104]
	b.ne	.LBB7_3
	ldr	w8, [x19, #272]
	cbnz	w8, .LBB7_3
	ldr	w8, [x19, #268]
	cbz	w8, .LBB7_9
.LBB7_3:
	mov	w8, wzr
.LBB7_4:
	ldr	w9, [x19, #2100]
	strb	w8, [x19, #2109]
	cbnz	w9, .LBB7_6
	ldr	w8, [x19, #264]
	cmp	w8, #230
	b.ne	.LBB7_8
.LBB7_6:
	mov	w8, wzr
.LBB7_7:
	strb	w8, [x19, #2107]
	adrp	x1, .L.str.82
	ldr	x0, [x20, #656]
	add	x1, x1, :lo12:.L.str.82
	mov	x2, xzr
	bl	of_find_property
	cmp	x0, #0
	cset	w8, eq
	strb	w8, [x19, #2108]
	ldp	x20, x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.LBB7_8:
	adrp	x1, .L.str.81
	ldr	x0, [x20, #656]
	add	x1, x1, :lo12:.L.str.81
	mov	x2, xzr
	bl	of_find_property
	cmp	x0, #0
	cset	w8, eq
	b	.LBB7_7
.LBB7_9:
	mov	w8, #1
	b	.LBB7_4
.Lfunc_end7:
	.size	ebc_ability_init, .Lfunc_end7-ebc_ability_init

	.p2align	2
	.type	ebc_buffer_manage_init,@function
ebc_buffer_manage_init:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-64]!
	ldp	w8, w9, [x0, #188]
	stp	x20, x19, [sp, #48]
	mov	x19, x0
	ldr	x20, [x0]
	stp	x24, x23, [sp, #16]
	stp	x22, x21, [sp, #32]
	mov	x29, sp
	mul	w8, w9, w8
	ldr	w9, [x0, #2100]
	str	wzr, [x0, #524]
	str	w8, [x0, #504]
	cbz	w9, .LBB8_2
	ldr	x8, [x19, #120]
	ldp	w9, w10, [x19, #244]
	ldp	w13, w12, [x19, #252]
	ldr	w11, [x8, #108]
	ldr	w8, [x8, #116]
	add	w9, w10, w9
	mul	w22, w11, w9
	add	w9, w13, w12
	madd	w9, w9, w11, w22
	mul	w8, w9, w8
	b	.LBB8_3
.LBB8_2:
	ldr	w9, [x19, #264]
	cmp	w9, #230
	lsr	w9, w8, #2
	lsr	w8, w8, #1
	csel	w22, wzr, wzr, ne
	csel	w8, w9, w8, ne
.LBB8_3:
	add	x1, x19, #536
	sxtw	x2, w8
	mov	x0, x20
	str	w8, [x19, #508]
	bl	ebc_alloc_dma_cma_buf
	cbnz	w0, .LBB8_71
	ldr	x8, [x19, #536]
	add	x1, x19, #608
	ldr	x9, [x19, #544]
	mov	x0, x20
	ldr	x10, [x19, #552]
	ldrsw	x2, [x19, #508]
	stp	x9, x8, [x19, #136]
	str	x10, [x19, #152]
	bl	ebc_alloc_dma_cma_buf
	cbnz	w0, .LBB8_73
	ldr	x8, [x19, #608]
	ldr	x0, [x19, #616]
	ldr	x9, [x19, #624]
	ldr	w10, [x19, #2100]
	stp	x0, x8, [x19, #160]
	str	x9, [x19, #176]
	cbz	w10, .LBB8_37
	ldr	x11, [x19, #120]
	ldr	w8, [x11, #112]
	cbz	w8, .LBB8_35
	ldr	w12, [x19, #284]
	mov	w16, #1024
	mov	x9, xzr
	mov	w10, wzr
	mov	w17, wzr
	mov	w14, wzr
	cmp	w12, #0
	ldr	w11, [x11, #108]
	mov	w12, #1
	cset	w13, ne
	mov	w15, #-16777216
	movk	w16, #65280, lsl #16
	b	.LBB8_9
.LBB8_8:
	add	w10, w10, #1
	add	x9, x9, x11
	cmp	w10, w8
	b.eq	.LBB8_34
.LBB8_9:
	cbz	w11, .LBB8_8
	mov	x0, xzr
	b	.LBB8_13
.LBB8_11:
	and	w3, w13, #0xff
	cmp	x0, x1
	csel	w1, w16, w15, lo
	and	w4, w12, #0xff
	bfi	w1, w3, #12, #8
	add	w3, w9, w0
	bfi	w1, w2, #11, #1
	and	w2, w14, #0xff
	orr	w1, w1, w4, lsl #15
	orr	w1, w1, w17, lsl #14
	orr	w1, w1, w2, lsl #13
	ldr	x2, [x19, #136]
	str	w1, [x2, w3, uxtw #2]
.LBB8_12:
	add	x0, x0, #1
	cmp	x11, x0
	b.eq	.LBB8_8
.LBB8_13:
	ldp	w2, w1, [x19, #244]
	add	w1, w1, w2
	cmp	w10, w1
	b.hs	.LBB8_17
	ldp	w1, w5, [x19, #220]
	ldp	w3, w4, [x19, #236]
	add	w3, w3, w1
	cmp	x0, x3
	add	w4, w4, w3
	cset	w3, hs
	cmp	w10, w2
	cset	w2, hs
	cmp	x0, x4
	cset	w4, lo
	csel	w12, w12, w2, lo
	add	w2, w5, w1
	cmp	x0, x2
	b.lo	.LBB8_19
	ldr	w5, [x19, #228]
	add	w2, w5, w2
	cmp	x0, x2
	b.hs	.LBB8_19
	mov	w2, wzr
	b	.LBB8_20
.LBB8_17:
	ldr	w14, [x19, #252]
	add	w14, w14, w1
	cmp	w10, w14
	b.ls	.LBB8_21
	ldr	w17, [x19, #284]
	mov	w14, wzr
	cmp	w17, #0
	csel	w13, wzr, w13, eq
	b	.LBB8_22
.LBB8_19:
	mov	w2, #1
.LBB8_20:
	tst	w17, #0xff
	and	w17, w3, w4
	cset	w3, eq
	tst	w3, w17
	csinc	w14, w14, wzr, eq
	b	.LBB8_32
.LBB8_21:
	mov	w13, #1
	mov	w14, #1
.LBB8_22:
	ldr	w1, [x19, #220]
	ldr	w17, [x19, #236]
	add	w17, w17, w1
	cmp	x0, x17
	b.lo	.LBB8_25
	ldr	w2, [x19, #240]
	add	w17, w2, w17
	cmp	x0, x17
	b.hs	.LBB8_25
	mov	w17, #1
	b	.LBB8_26
.LBB8_25:
	mov	w17, wzr
.LBB8_26:
	ldr	w2, [x19, #224]
	add	w2, w2, w1
	cmp	x0, x2
	b.lo	.LBB8_31
	ldr	w3, [x19, #288]
	cbnz	w3, .LBB8_29
	ldr	w3, [x19, #228]
.LBB8_29:
	add	w2, w3, w2
	cmp	x0, x2
	b.hs	.LBB8_31
	mov	w2, wzr
	b	.LBB8_32
.LBB8_31:
	mov	w2, #1
.LBB8_32:
	ldr	x3, [x19, #120]
	mov	w1, w1
	ldr	w3, [x3, #116]
	cmp	w3, #2
	b.ne	.LBB8_11
	cmp	x0, x1
	lsl	w3, w12, #15
	cset	w1, lo
	bfi	w3, w17, #14, #1
	lsl	w1, w1, #10
	bfi	w1, w13, #12, #20
	bfi	w1, w2, #11, #1
	add	w2, w9, w0
	orr	w1, w1, w14, lsl #13
	orr	w1, w1, w3
	ldr	x3, [x19, #136]
	strh	w1, [x3, w2, uxtw #1]
	b	.LBB8_12
.LBB8_34:
	ldr	x0, [x19, #160]
.LBB8_35:
	ldr	x1, [x19, #136]
	ldr	x2, [x19, #152]
	bl	memcpy
	ldr	w8, [x19, #2100]
	cbz	w8, .LBB8_37
	ldr	x8, [x19, #120]
	ldr	x10, [x19, #136]
	ldr	x11, [x19, #160]
	ldr	w9, [x8, #116]
	mul	w9, w9, w22
	add	x9, x10, x9
	str	x9, [x19, #1840]
	ldr	w9, [x8, #116]
	mul	w9, w9, w22
	add	x9, x11, x9
	str	x9, [x19, #1848]
	ldr	w9, [x8, #116]
	mul	w9, w9, w22
	add	x9, x10, x9
	str	x9, [x19, #1840]
	ldr	w8, [x8, #116]
	mul	w8, w8, w22
	add	x8, x11, x8
	b	.LBB8_38
.LBB8_37:
	ldr	x9, [x19, #136]
	ldr	x8, [x19, #160]
	str	x9, [x19, #1840]
.LBB8_38:
	ldrb	w9, [x19, #2109]
	str	x8, [x19, #1848]
	cbz	w9, .LBB8_41
	add	x1, x19, #1616
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	bl	ebc_alloc_dma_cma_buf
	cbnz	w0, .LBB8_77
	add	x1, x19, #1688
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	bl	ebc_alloc_dma_cma_buf
	cbnz	w0, .LBB8_78
.LBB8_41:
	bl	ebc_buf_list_init
	cbnz	w0, .LBB8_75
	add	x23, x19, #528
	adrp	x1, .L.str.87
	ldr	x0, [x20, #656]
	add	x1, x1, :lo12:.L.str.87
	mov	x2, x23
	mov	w3, #1
	mov	x4, xzr
	bl	of_property_read_variable_u32_array
	tbnz	w0, #31, .LBB8_44
	ldr	w8, [x23]
	sub	w8, w8, #5
	cmn	w8, #3
	b.hi	.LBB8_45
.LBB8_44:
	mov	w8, #4
	str	w8, [x23]
.LBB8_45:
	mov	x22, xzr
	add	x24, x19, #680
.LBB8_46:
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	mov	x1, x24
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_76
	ldr	w0, [x19, #524]
	add	w8, w0, #1
	str	w8, [x19, #524]
	ldp	x1, x2, [x24, #8]
	str	w0, [x24, #24]
	bl	ebc_dsp_buf_init
	cbnz	w0, .LBB8_70
	ldrsw	x8, [x23]
	add	x22, x22, #1
	add	x24, x24, #72
	cmp	x22, x8
	b.lt	.LBB8_46
	ldrb	w8, [x19, #2107]
	cbz	w8, .LBB8_52
	add	x1, x19, #1112
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_81
	ldr	w8, [x19, #524]
	mov	w1, #255
	ldr	x0, [x19, #1120]
	ldrsw	x2, [x19, #504]
	add	w9, w8, #1
	str	w8, [x19, #1136]
	str	w9, [x19, #524]
	bl	memset
	ldr	w0, [x19, #1136]
	ldr	x1, [x19, #1120]
	ldr	x2, [x19, #1128]
	bl	ebc_osd_buf_init
	cbnz	w0, .LBB8_70
.LBB8_52:
	add	x1, x19, #968
	mov	x0, x20
	mov	w2, #1048576
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_72
	ldr	x8, [x19, #976]
	ldrb	w9, [x19, #2107]
	str	x8, [x19, #1824]
	cbz	w9, .LBB8_58
	add	x1, x19, #1040
	mov	x0, x20
	mov	w2, #1048576
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_72
	ldr	x8, [x19, #1048]
	ldrb	w9, [x19, #2107]
	str	x8, [x19, #1832]
	cbz	w9, .LBB8_58
	mov	w8, #1
	ldrb	w9, [x19, #2108]
	cbnz	w9, .LBB8_59
.LBB8_57:
	cbnz	w8, .LBB8_62
	b	.LBB8_61
.LBB8_58:
	mov	w8, wzr
	str	xzr, [x19, #1832]
	ldrb	w9, [x19, #2108]
	cbz	w9, .LBB8_57
.LBB8_59:
	add	x1, x19, #1184
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_86
	ldr	w9, [x19, #524]
	ldrb	w8, [x19, #2107]
	add	w10, w9, #1
	str	w9, [x19, #1208]
	str	w10, [x19, #524]
	cbnz	w8, .LBB8_62
.LBB8_61:
	ldrb	w8, [x19, #2104]
	cbz	w8, .LBB8_69
.LBB8_62:
	add	x1, x19, #1256
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_79
	ldr	x0, [x19, #1264]
	mov	w1, #255
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	w8, [x19, #524]
	add	x1, x19, #1328
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	add	w9, w8, #1
	str	w8, [x19, #1280]
	str	w9, [x19, #524]
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_80
	ldr	x0, [x19, #1336]
	mov	w1, #255
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	w8, [x19, #524]
	add	x1, x19, #1472
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	add	w9, w8, #1
	str	w8, [x19, #1352]
	str	w9, [x19, #524]
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_84
	ldr	x0, [x19, #1480]
	mov	w1, wzr
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	w8, [x19, #524]
	add	x1, x19, #1544
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	add	w9, w8, #1
	str	w8, [x19, #1496]
	str	w9, [x19, #524]
	bl	ebc_alloc_dma_buf
	cbnz	w0, .LBB8_85
	ldr	x0, [x19, #1552]
	mov	w1, wzr
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	w8, [x19, #524]
	ldrb	w10, [x19, #2104]
	add	w9, w8, #1
	str	w8, [x19, #1568]
	str	w9, [x19, #524]
	cbz	w10, .LBB8_69
	add	x1, x19, #1400
	ldrsw	x2, [x19, #504]
	mov	x0, x20
	bl	ebc_alloc_dma_buf
	mov	w21, w0
	cbnz	w0, .LBB8_87
	ldr	x0, [x19, #1408]
	mov	w1, wzr
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	w8, [x19, #524]
	add	w9, w8, #1
	str	w8, [x19, #1424]
	str	w9, [x19, #524]
	b	.LBB8_90
.LBB8_69:
	mov	w21, wzr
	b	.LBB8_90
.LBB8_70:
	adrp	x1, .L.str.89
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.89
	b	.LBB8_82
.LBB8_71:
	mov	w21, w0
	mov	w2, wzr
	b	.LBB8_74
.LBB8_72:
	adrp	x1, .L.str.91
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.91
	b	.LBB8_88
.LBB8_73:
	mov	w21, w0
	mov	w2, #1
.LBB8_74:
	adrp	x1, .L.str.83
	mov	x0, x20
	add	x1, x1, :lo12:.L.str.83
	b	.LBB8_83
.LBB8_75:
	adrp	x1, .L.str.86
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.86
	b	.LBB8_88
.LBB8_76:
	adrp	x1, .L.str.88
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.88
	b	.LBB8_82
.LBB8_77:
	adrp	x1, .L.str.84
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.84
	b	.LBB8_88
.LBB8_78:
	adrp	x1, .L.str.85
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.85
	b	.LBB8_88
.LBB8_79:
	adrp	x1, .L.str.93
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.93
	b	.LBB8_88
.LBB8_80:
	adrp	x1, .L.str.94
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.94
	b	.LBB8_88
.LBB8_81:
	adrp	x1, .L.str.90
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.90
.LBB8_82:
	mov	x0, x20
	mov	w2, w22
.LBB8_83:
	mov	w3, w21
	bl	_dev_err
	b	.LBB8_89
.LBB8_84:
	adrp	x1, .L.str.95
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.95
	b	.LBB8_88
.LBB8_85:
	adrp	x1, .L.str.96
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.96
	b	.LBB8_88
.LBB8_86:
	adrp	x1, .L.str.92
	mov	w21, w0
	add	x1, x1, :lo12:.L.str.92
	b	.LBB8_88
.LBB8_87:
	adrp	x1, .L.str.97
	add	x1, x1, :lo12:.L.str.97
.LBB8_88:
	mov	x0, x20
	mov	w2, w21
	bl	_dev_err
.LBB8_89:
	mov	x0, x19
	bl	ebc_buffer_manage_uninit
.LBB8_90:
	mov	w0, w21
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x29, x30, [sp], #64
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end8:
	.size	ebc_buffer_manage_init, .Lfunc_end8-ebc_buffer_manage_init

	.p2align	2
	.type	ebc_task_init,@function
ebc_task_init:
	sub	sp, sp, #64
	str	x30, [x18], #8
	stp	x29, x30, [sp, #16]
	adrp	x3, .L.str.98
	stp	x22, x21, [sp, #32]
	mov	w9, #99
	stp	x20, x19, [sp, #48]
	mrs	x8, SP_EL0
	mov	x19, x0
	adrp	x0, ebc_assist_thread
	ldr	x8, [x8, #1584]
	add	x0, x0, :lo12:ebc_assist_thread
	add	x3, x3, :lo12:.L.str.98
	mov	x1, x19
	mov	w2, #-1
	add	x29, sp, #16
	str	x8, [sp, #8]
	str	w9, [sp]
	bl	kthread_create_on_node
	adrp	x20, ebc_assist_task
	cmn	x0, #4095
	str	x0, [x20, :lo12:ebc_assist_task]
	b.hs	.LBB9_15
	mov	x2, sp
	mov	w1, #1
	bl	sched_setscheduler_nocheck
	ldr	w8, [x19, #1776]
	cmp	w8, #8
	b.lt	.LBB9_3
	adrp	x1, cpu_bit_bitmap+56
	ldr	x0, [x20, :lo12:ebc_assist_task]
	add	x1, x1, :lo12:cpu_bit_bitmap+56
	bl	set_cpus_allowed_ptr
.LBB9_3:
	ldr	x8, [x20, :lo12:ebc_assist_task]
	add	x0, x8, #64
	//APP
.Ltmp2:
	b	.Ltmp1
.Ltmp3:
	.section	.altinstructions,"a",@progbits
.Ltmp4:
	.word	.Ltmp2-.Ltmp4
.Ltmp5:
	.word	alt_cb_patch_nops-.Ltmp5
	.hword	32794
	.byte	.Ltmp3-.Ltmp2
	.byte	.Ltmp6-.Ltmp7
	.text

.Ltmp7:
.Ltmp6:

	//NO_APP
	mov	w8, #1
	//APP
	ldadd	w8, w8, [x0]
	//NO_APP
	cbz	w8, .LBB9_22
.LBB9_5:
	add	w9, w8, #1
	orr	w8, w9, w8
	tbnz	w8, #31, .LBB9_18
.LBB9_6:
	adrp	x0, ebc_thread
	adrp	x3, .L.str.100
	add	x0, x0, :lo12:ebc_thread
	add	x3, x3, :lo12:.L.str.100
	mov	x1, x19
	mov	w2, #-1
	bl	kthread_create_on_node
	adrp	x20, ebc_task
	cmn	x0, #4095
	str	x0, [x20, :lo12:ebc_task]
	b.hs	.LBB9_16
	mov	x2, sp
	mov	w1, #1
	bl	sched_setscheduler_nocheck
	ldr	w8, [x19, #1776]
	cmp	w8, #8
	b.lt	.LBB9_9
	adrp	x1, cpu_bit_bitmap+64
	ldr	x0, [x20, :lo12:ebc_task]
	add	x1, x1, :lo12:cpu_bit_bitmap+64
	bl	set_cpus_allowed_ptr
.LBB9_9:
	ldr	x8, [x20, :lo12:ebc_task]
	add	x0, x8, #64
	//APP
.Ltmp9:
	b	.Ltmp8
.Ltmp10:
	.section	.altinstructions,"a",@progbits
.Ltmp11:
	.word	.Ltmp9-.Ltmp11
.Ltmp12:
	.word	alt_cb_patch_nops-.Ltmp12
	.hword	32794
	.byte	.Ltmp10-.Ltmp9
	.byte	.Ltmp13-.Ltmp14
	.text

.Ltmp14:
.Ltmp13:

	//NO_APP
	mov	w8, #1
	//APP
	ldadd	w8, w8, [x0]
	//NO_APP
	cbz	w8, .LBB9_25
.LBB9_11:
	add	w9, w8, #1
	orr	w8, w9, w8
	tbnz	w8, #31, .LBB9_19
.LBB9_12:
	adrp	x20, .L.str.102
	adrp	x3, .L.str.103
	add	x20, x20, :lo12:.L.str.102
	mov	w1, #14
	add	x3, x3, :lo12:.L.str.103
	mov	x0, x20
	movk	w1, #10, lsl #16
	mov	w2, #1
	bl	alloc_workqueue
	mov	x22, #68719476704
	add	x8, x19, #24
	adrp	x21, delayed_work_timer_fn
	mov	w2, #2097152
	add	x21, x21, :lo12:delayed_work_timer_fn
	mov	x3, xzr
	stp	x0, x22, [x19, #8]
	add	x0, x19, #48
	str	x8, [x19, #24]
	mov	x1, x21
	str	x8, [x19, #32]
	adrp	x8, ebc_delay_power_off
	add	x8, x8, :lo12:ebc_delay_power_off
	mov	x4, xzr
	str	x8, [x19, #40]
	bl	init_timer_key
	adrp	x3, .L.str.104
	mov	w1, #14
	add	x3, x3, :lo12:.L.str.104
	mov	x0, x20
	movk	w1, #10, lsl #16
	mov	w2, #1
	bl	alloc_workqueue
	add	x8, x19, #120
	stp	x0, x22, [x19, #104]
	add	x0, x19, #144
	mov	x1, x21
	mov	w2, #2097152
	mov	x3, xzr
	str	x8, [x19, #120]
	mov	x4, xzr
	str	x8, [x19, #128]
	adrp	x8, ebc_wake_up_for_ghost_rm_last
	add	x8, x8, :lo12:ebc_wake_up_for_ghost_rm_last
	str	x8, [x19, #136]
	bl	init_timer_key
	mov	w0, wzr
.LBB9_13:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	b.ne	.LBB9_20
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x29, x30, [sp, #16]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #64
	ret
.LBB9_15:
	adrp	x1, .L.str.99
	ldr	x0, [x19]
	add	x1, x1, :lo12:.L.str.99
	b	.LBB9_17
.LBB9_16:
	ldr	x0, [x19]
	adrp	x1, .L.str.101
	add	x1, x1, :lo12:.L.str.101
.LBB9_17:
	bl	_dev_err
	mov	w0, #-1
	b	.LBB9_13
.LBB9_18:
	mov	w1, #1
	b	.LBB9_23
.LBB9_19:
	mov	w1, #1
	b	.LBB9_26
.LBB9_20:
	bl	__stack_chk_fail
.Ltmp1:
.LBB9_21:
	//APP
	// atomic_fetch_add_relaxed
	prfm	pstl1strm, [x0]
.Ltmp15:
	ldxr	w8, [x0]
	add	w9, w8, #1
	stxr	w10, w9, [x0]
	cbnz	w10, .Ltmp15

	//NO_APP
	cbnz	w8, .LBB9_5
.LBB9_22:
	mov	w1, #2
.LBB9_23:
	bl	refcount_warn_saturate
	b	.LBB9_6
.Ltmp8:
.LBB9_24:
	//APP
	// atomic_fetch_add_relaxed
	prfm	pstl1strm, [x0]
.Ltmp16:
	ldxr	w8, [x0]
	add	w9, w8, #1
	stxr	w10, w9, [x0]
	cbnz	w10, .Ltmp16

	//NO_APP
	cbnz	w8, .LBB9_11
.LBB9_25:
	mov	w1, #2
.LBB9_26:
	bl	refcount_warn_saturate
	b	.LBB9_12
.Lfunc_end9:
	.size	ebc_task_init, .Lfunc_end9-ebc_task_init

	.p2align	2
	.type	ebc_other_init,@function
ebc_other_init:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	mov	x8, #8589934592
	add	x9, x0, #1564
	mov	w10, #34584
	stp	x20, x19, [sp, #16]
	mov	x29, sp
	mov	x19, x0
	add	x20, x0, x10
	str	xzr, [x0, #1808]
	str	x8, [x9]
	strb	wzr, [x0, #1560]
	bl	ebc_get_init_log_level
	mov	x9, #1
	ldrb	w8, [x19, #1800]
	movk	x9, #2, lsl #32
	mov	w10, #1
	str	w0, [x19, #1784]
	cmp	w8, #0
	mov	x8, #4294967297
	stur	x9, [x20, #44]
	mov	w9, #10
	csel	w9, wzr, w9, eq
	adds	x0, x19, #1576
	str	x8, [x20, #80]
	ldr	w8, [x19, #212]
	str	wzr, [x20, #76]
	stp	w10, w9, [x20, #36]
	mov	w9, #34703
	add	x9, x19, x9
	stp	w8, wzr, [x20, #108]
	mov	w8, #-1
	str	wzr, [x20, #4]
	strb	w10, [x20, #32]
	strh	wzr, [x9, #4]
	str	wzr, [x9]
	mov	w9, #34712
	add	x9, x19, x9
	strh	wzr, [x20, #100]
	strb	w10, [x20, #118]
	strb	wzr, [x19, #1774]
	str	w8, [x20, #28]
	str	xzr, [x19, #1472]
	str	xzr, [x19, #1464]
	strh	w10, [x20]
	str	w8, [x19, #1492]
	str	wzr, [x19, #216]
	str	wzr, [x9]
	stur	wzr, [x9, #3]
	b.eq	.LBB10_2
	adrp	x8, .L.str.189
	str	xzr, [x19, #1760]
	add	x8, x8, :lo12:.L.str.189
	str	xzr, [x19, #1752]
	str	xzr, [x19, #1744]
	str	xzr, [x19, #1736]
	str	xzr, [x19, #1728]
	str	xzr, [x19, #1720]
	str	xzr, [x19, #1712]
	str	xzr, [x19, #1704]
	str	xzr, [x19, #1696]
	str	xzr, [x19, #1688]
	str	xzr, [x19, #1680]
	str	xzr, [x19, #1672]
	str	xzr, [x19, #1664]
	str	xzr, [x19, #1656]
	str	xzr, [x19, #1648]
	str	xzr, [x19, #1640]
	str	xzr, [x19, #1632]
	str	xzr, [x19, #1624]
	str	xzr, [x19, #1616]
	str	xzr, [x19, #1608]
	str	xzr, [x19, #1600]
	str	xzr, [x19, #1592]
	str	xzr, [x19, #1584]
	str	x8, [x19, #1576]
.LBB10_2:
	bl	wakeup_source_add
	str	wzr, [x19, #1768]
	ldp	x20, x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end10:
	.size	ebc_other_init, .Lfunc_end10-ebc_other_init

	.p2align	2
	.type	ebc_logo_init,@function
ebc_logo_init:
	sub	sp, sp, #256
	str	x30, [x18], #8
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	stp	x28, x27, [sp, #176]
	adrp	x9, saved_command_line
	stp	x26, x25, [sp, #192]
	mov	x25, x0
	stp	x24, x23, [sp, #208]
	stp	x22, x21, [sp, #224]
	stp	x20, x19, [sp, #240]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	x20, x1
	adrp	x1, .L.str.190
	add	x1, x1, :lo12:.L.str.190
	stur	x8, [x29, #-8]
	ldr	x21, [x9, :lo12:saved_command_line]
	str	xzr, [sp, #64]
	ldr	x19, [x0]
	mov	x0, x21
	bl	strstr
	adrp	x1, .L.str.191
	mov	x24, x0
	add	x1, x1, :lo12:.L.str.191
	mov	x0, x21
	bl	strstr
	adrp	x1, .L.str.192
	mov	x26, x0
	ldp	w22, w23, [x20, #76]
	ldr	x0, [x19, #656]
	add	x1, x1, :lo12:.L.str.192
	add	x5, sp, #72
	mov	x2, xzr
	mov	w3, wzr
	mov	w4, wzr
	stp	xzr, xzr, [sp, #48]
	stp	xzr, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	stp	xzr, xzr, [sp]
	stp	xzr, xzr, [sp, #136]
	stp	xzr, xzr, [sp, #120]
	stp	xzr, xzr, [sp, #104]
	stp	xzr, xzr, [sp, #88]
	stp	xzr, xzr, [sp, #72]
	bl	__of_parse_phandle_with_args
	cbnz	w0, .LBB11_28
	ldr	x0, [sp, #72]
	cbz	x0, .LBB11_28
	mov	x2, sp
	mov	w1, wzr
	bl	of_address_to_resource
	cbnz	w0, .LBB11_30
	ldp	x21, x8, [sp]
	mul	w9, w23, w22
	lsr	w2, w9, #1
	sub	x8, x8, x21
	add	x8, x8, #1
	cmp	w2, w8
	b.gt	.LBB11_31
	sxtw	x22, w8
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	mov	w3, #1
	bl	devm_memremap
	cbz	x0, .LBB11_32
	mov	x23, x0
	cbz	x24, .LBB11_8
	adrp	x1, .L.str.196
	add	x2, sp, #68
	add	x1, x1, :lo12:.L.str.196
	mov	x0, x24
	bl	sscanf
	ldr	w2, [sp, #68]
	cmp	x21, x2
	b.ls	.LBB11_34
	mov	x24, xzr
.LBB11_8:
	mov	w28, #1
	cbz	x26, .LBB11_36
.LBB11_9:
	adrp	x1, .L.str.199
	add	x2, sp, #64
	add	x1, x1, :lo12:.L.str.199
	mov	x0, x26
	bl	sscanf
	ldr	w2, [sp, #64]
	cmp	x21, x2
	b.ls	.LBB11_39
	mov	x26, xzr
	mov	w27, #1
	cbnz	w28, .LBB11_37
.LBB11_11:
	adrp	x0, .L.str.203
	add	x0, x0, :lo12:.L.str.203
	bl	ebc_empty_buf_get
	cbz	x0, .LBB11_17
	ldp	w8, w9, [x20, #76]
	mul	w8, w9, w8
	cmp	w8, #2
	b.lo	.LBB11_15
	lsr	w8, w8, #1
	ldr	x9, [x0, #8]
	mov	x10, x24
.LBB11_14:
	ldrb	w11, [x10], #1
	subs	w8, w8, #1
	lsl	w12, w11, #4
	and	w11, w11, #0xf0
	strb	w12, [x9]
	strb	w11, [x9, #1]
	add	x9, x9, #2
	b.ne	.LBB11_14
.LBB11_15:
	mov	w8, #7
	str	xzr, [x0, #40]
	mov	w9, #1
	str	w8, [x0, #32]
	ldr	w8, [x20, #76]
	str	w8, [x0, #48]
	ldr	w8, [x20, #80]
	stp	w8, w9, [x0, #52]
.LBB11_16:
	bl	ebc_add_to_dsp_buf_list_tail
.LBB11_17:
	tbnz	w27, #0, .LBB11_23
	adrp	x0, .L.str.203
	add	x0, x0, :lo12:.L.str.203
	bl	ebc_empty_buf_get
	cbz	x0, .LBB11_23
	ldp	w8, w9, [x20, #76]
	mul	w8, w9, w8
	cmp	w8, #2
	b.lo	.LBB11_22
	lsr	w8, w8, #1
	ldr	x9, [x0, #8]
	mov	x10, x26
.LBB11_21:
	ldrb	w11, [x10], #1
	subs	w8, w8, #1
	lsl	w12, w11, #4
	and	w11, w11, #0xf0
	strb	w12, [x9]
	strb	w11, [x9, #1]
	add	x9, x9, #2
	b.ne	.LBB11_21
.LBB11_22:
	mov	w8, #7
	str	xzr, [x0, #40]
	mov	w9, #1
	str	w8, [x0, #32]
	ldr	w8, [x20, #76]
	str	w8, [x0, #48]
	ldr	w8, [x20, #80]
	stp	w8, w9, [x0, #52]
	bl	ebc_add_to_dsp_buf_list_tail
.LBB11_23:
	adrp	x8, ebc_task
	ldr	x0, [x8, :lo12:ebc_task]
	bl	wake_up_process
	cbz	x24, .LBB11_25
.LBB11_24:
	mov	x0, x24
	bl	kfree
.LBB11_25:
	cbz	x26, .LBB11_27
	mov	x0, x26
	bl	kfree
.LBB11_27:
	mov	x0, x19
	mov	x1, x23
	bl	devm_memunmap
	add	x1, x22, x21
	mov	x0, x21
	bl	ebc_logo_free_reserved_area
.LBB11_28:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB11_45
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	x29, x30, [sp, #160]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #256
	ret
.LBB11_30:
	adrp	x1, .L.str.193
	add	x1, x1, :lo12:.L.str.193
	b	.LBB11_33
.LBB11_31:
	adrp	x1, .L.str.194
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.194
	bl	_dev_err
	b	.LBB11_28
.LBB11_32:
	adrp	x1, .L.str.195
	add	x1, x1, :lo12:.L.str.195
.LBB11_33:
	mov	x0, x19
	bl	_dev_err
	b	.LBB11_28
.LBB11_34:
	adrp	x1, .L.str.197
	ldr	x0, [x25, #304]
	add	x1, x1, :lo12:.L.str.197
	bl	_dev_info
	ldp	w9, w8, [x20, #76]
	mov	w1, #3520
	mul	w8, w8, w9
	lsr	w0, w8, #1
	bl	__kmalloc
	cbz	x0, .LBB11_43
	ldp	w9, w8, [x20, #76]
	ldr	w10, [sp, #68]
	mov	x24, x0
	mul	w8, w8, w9
	sub	x9, x10, x21
	add	x1, x23, x9
	lsr	w2, w8, #1
	bl	memcpy
	mov	w28, wzr
	cbnz	x26, .LBB11_9
.LBB11_36:
	mov	w27, #1
	cbz	w28, .LBB11_11
.LBB11_37:
	adrp	x1, .L.str.202
	ldr	x0, [x25, #304]
	add	x1, x1, :lo12:.L.str.202
	bl	_dev_info
	ldr	x0, [x25, #16]
	cbz	x0, .LBB11_41
	bl	ebc_pmic_verity_vcom
	b	.LBB11_42
.LBB11_39:
	adrp	x1, .L.str.200
	ldr	x0, [x25, #304]
	add	x1, x1, :lo12:.L.str.200
	bl	_dev_info
	ldp	w9, w8, [x20, #76]
	mov	w1, #3520
	mul	w8, w8, w9
	lsr	w0, w8, #1
	bl	__kmalloc
	mov	x26, x0
	cbz	x0, .LBB11_44
	ldp	w9, w8, [x20, #76]
	ldr	w10, [sp, #64]
	mov	x0, x26
	mul	w8, w8, w9
	sub	x9, x10, x21
	add	x1, x23, x9
	lsr	w2, w8, #1
	bl	memcpy
	mov	w27, wzr
	cbz	w28, .LBB11_11
	b	.LBB11_37
.LBB11_41:
	ldr	x0, [x25, #24]
	bl	ebc_regulator_verity_vcom
.LBB11_42:
	adrp	x0, .L.str.204
	add	x0, x0, :lo12:.L.str.204
	bl	ebc_empty_buf_get
	ldp	w8, w9, [x20, #76]
	mov	x25, x0
	ldr	x0, [x0, #8]
	mov	w1, #240
	mul	w2, w9, w8
	bl	memset
	mov	w8, #17
	str	xzr, [x25, #40]
	mov	w9, #1
	mov	x0, x25
	str	w8, [x25, #32]
	ldr	w8, [x20, #76]
	str	w8, [x25, #48]
	ldr	w8, [x20, #80]
	stp	w8, w9, [x25, #52]
	b	.LBB11_16
.LBB11_43:
	adrp	x1, .L.str.198
	ldr	x0, [x25, #304]
	add	x1, x1, :lo12:.L.str.198
	bl	_dev_err
	b	.LBB11_27
.LBB11_44:
	adrp	x1, .L.str.201
	ldr	x0, [x25, #304]
	add	x1, x1, :lo12:.L.str.201
	bl	_dev_err
	cbnz	x24, .LBB11_24
	b	.LBB11_25
.LBB11_45:
	bl	__stack_chk_fail
.Lfunc_end11:
	.size	ebc_logo_init, .Lfunc_end11-ebc_logo_init

	.p2align	2
	.type	ebc_sysfs_init,@function
ebc_sysfs_init:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	str	x19, [sp, #16]
	mov	x19, x0
	adrp	x0, ebc_misc
	mov	x29, sp
	add	x0, x0, :lo12:ebc_misc
	bl	misc_register
	adrp	x0, waveform_misc
	add	x0, x0, :lo12:waveform_misc
	bl	misc_register
	ldrb	w8, [x19, #1804]
	cbz	w8, .LBB12_2
	adrp	x0, transition_lut_misc
	add	x0, x0, :lo12:transition_lut_misc
	bl	misc_register
.LBB12_2:
	adrp	x1, dev_attr_waveform_version
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_waveform_version
	bl	device_create_file
	adrp	x1, dev_attr_pmic_name
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_pmic_name
	bl	device_create_file
	adrp	x1, dev_attr_pmic_temp
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_pmic_temp
	bl	device_create_file
	adrp	x1, dev_attr_pmic_vcom
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_pmic_vcom
	bl	device_create_file
	adrp	x1, dev_attr_ebc_version
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_ebc_version
	bl	device_create_file
	adrp	x1, dev_attr_ebc_state
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_ebc_state
	bl	device_create_file
	adrp	x1, dev_attr_ebc_buf_state
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_ebc_buf_state
	bl	device_create_file
	adrp	x1, dev_attr_auto_frame_state
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_auto_frame_state
	bl	device_create_file
	adrp	x1, dev_attr_ebc_debug_level
	ldr	x0, [x19]
	add	x1, x1, :lo12:dev_attr_ebc_debug_level
	bl	device_create_file
	ldr	x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end12:
	.size	ebc_sysfs_init, .Lfunc_end12-ebc_sysfs_init

	.p2align	2
	.type	ebc_buffer_manage_uninit,@function
ebc_buffer_manage_uninit:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	stp	x20, x19, [sp, #32]
	mov	x19, x0
	ldr	x8, [x0, #1552]
	str	x21, [sp, #16]
	mov	x29, sp
	cbz	x8, .LBB13_2
	add	x0, x19, #1544
	bl	ebc_free_dma_buf
.LBB13_2:
	ldr	x8, [x19, #1408]
	cbz	x8, .LBB13_4
	add	x0, x19, #1400
	bl	ebc_free_dma_buf
.LBB13_4:
	ldr	x8, [x19, #1336]
	cbz	x8, .LBB13_6
	add	x0, x19, #1328
	bl	ebc_free_dma_buf
.LBB13_6:
	ldr	x8, [x19, #1264]
	cbz	x8, .LBB13_8
	add	x0, x19, #1256
	bl	ebc_free_dma_buf
.LBB13_8:
	ldr	x8, [x19, #1480]
	cbz	x8, .LBB13_10
	add	x0, x19, #1472
	bl	ebc_free_dma_buf
.LBB13_10:
	ldr	x8, [x19, #1192]
	cbz	x8, .LBB13_12
	add	x0, x19, #1184
	bl	ebc_free_dma_buf
.LBB13_12:
	ldr	x8, [x19, #976]
	cbz	x8, .LBB13_14
	add	x0, x19, #968
	bl	ebc_free_dma_buf
.LBB13_14:
	ldr	x8, [x19, #1048]
	cbz	x8, .LBB13_16
	add	x0, x19, #1040
	bl	ebc_free_dma_buf
.LBB13_16:
	ldr	x8, [x19, #1120]
	cbz	x8, .LBB13_18
	add	x0, x19, #1112
	bl	ebc_free_dma_buf
.LBB13_18:
	ldr	w8, [x19, #528]
	cmp	w8, #1
	b.lt	.LBB13_23
	mov	x21, xzr
	add	x20, x19, #680
	b	.LBB13_21
.LBB13_20:
	add	x21, x21, #1
	add	x20, x20, #72
	cmp	x21, w8, sxtw
	b.ge	.LBB13_23
.LBB13_21:
	ldr	x9, [x20, #8]
	cbz	x9, .LBB13_20
	mov	x0, x20
	bl	ebc_free_dma_buf
	ldr	w8, [x19, #528]
	b	.LBB13_20
.LBB13_23:
	bl	ebc_buf_uninit
	ldr	x8, [x19, #544]
	cbz	x8, .LBB13_25
	add	x0, x19, #536
	bl	ebc_free_dma_buf
.LBB13_25:
	ldr	x8, [x19, #616]
	cbz	x8, .LBB13_27
	add	x0, x19, #608
	bl	ebc_free_dma_buf
.LBB13_27:
	ldp	x20, x19, [sp, #32]
	ldr	x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end13:
	.size	ebc_buffer_manage_uninit, .Lfunc_end13-ebc_buffer_manage_uninit

	.p2align	2
	.type	ebc_assist_thread,@function
ebc_assist_thread:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-96]!
	adrp	x8, global_ebc
	stp	x28, x27, [sp, #16]
	stp	x24, x23, [sp, #48]
	mov	w9, #34896
	stp	x22, x21, [sp, #64]
	adrp	x22, ebc_assist_finished_flag_sem
	ldr	x27, [x8, :lo12:global_ebc]
	adrp	x23, .L.str.107
	stp	x26, x25, [sp, #32]
	mov	w25, #2
	stp	x20, x19, [sp, #80]
	mov	w26, #257
	add	x28, x27, x9
	add	x21, x27, #304
	mov	w19, #1
	mov	w20, #552
	add	x22, x22, :lo12:ebc_assist_finished_flag_sem
	add	x23, x23, :lo12:.L.str.107
	mov	x29, sp
	//APP
	mrs	x24, SP_EL0
	//NO_APP
	b	.LBB14_3
.LBB14_1:
	ldrsw	x8, [x27, #184]
	mov	x1, x21
	mov	w2, #3
	add	x8, x27, x8, lsl #3
	ldr	x0, [x8, #1840]
	bl	get_full_or_part_data
.LBB14_2:
	mov	x0, x22
	bl	up
	bl	schedule
.LBB14_3:
	str	w25, [x24, #48]
	//APP
	dmb	ish
	//NO_APP
	ldrb	w8, [x28, #114]
	ldrb	w9, [x28, #115]
	orr	w8, w9, w8
	tst	w8, #0xff
	strb	w8, [x28, #116]
	b.ne	.LBB14_5
	ldrb	w8, [x27, #2078]
	cbz	w8, .LBB14_13
.LBB14_5:
	ldr	w8, [x28]
	cbz	w8, .LBB14_10
	cmp	w8, #1
	b.ne	.LBB14_2
	ldr	w8, [x27, #2088]
	cmp	w8, #2
	b.lt	.LBB14_2
	ldr	x0, [x21]
	mov	x1, x23
.LBB14_9:
	adrp	x2, .L.str.106
	add	x2, x2, :lo12:.L.str.106
	bl	_dev_info
	b	.LBB14_2
.LBB14_10:
	ldr	w8, [x27, #1872]
	cmp	w8, #9
	b.hi	.LBB14_1
	lsl	w8, w19, w8
	tst	w8, w20
	b.eq	.LBB14_1
	ldrsw	x8, [x27, #184]
	mov	x1, x21
	mov	w2, #3
	add	x8, x27, x8, lsl #3
	ldr	x0, [x8, #1840]
	bl	get_auto_data
	b	.LBB14_2
.LBB14_13:
	ldrb	w8, [x28, #81]
	cbz	w8, .LBB14_16
	ldrb	w8, [x28, #108]
	cbz	w8, .LBB14_5
	ldrb	w8, [x28, #109]
	cbnz	w8, .LBB14_17
	b	.LBB14_5
.LBB14_16:
	ldr	w8, [x28, #16]
	cmp	w8, #0
	b.gt	.LBB14_5
.LBB14_17:
	ldrb	w8, [x27, #2076]
	str	wzr, [x28, #16]
	strh	w26, [x28, #108]
	strb	w19, [x28, #110]
	cbnz	w8, .LBB14_5
	ldrb	w8, [x27, #2077]
	cbnz	w8, .LBB14_5
	ldr	w8, [x27, #2088]
	cmp	w8, #2
	b.lt	.LBB14_2
	adrp	x1, .L.str.105
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.105
	b	.LBB14_9
.Lfunc_end14:
	.size	ebc_assist_thread, .Lfunc_end14-ebc_assist_thread

	.p2align	2
	.type	ebc_thread,@function
ebc_thread:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-96]!
	stp	x28, x27, [sp, #16]
	mov	x29, sp
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	sub	sp, sp, #1184
	adrp	x8, global_ebc
	ldr	x19, [x8, :lo12:global_ebc]
	mov	w8, #34888
	add	x23, x19, x8
	add	x8, x19, #304
	str	x8, [sp, #128]
	bl	ebc_empty_osd_buf_get
	mov	w8, #18504
	add	x20, x19, #2088
	add	x8, x19, x8
	mov	w22, wzr
	add	x9, x19, #2120
	mov	w27, #1
	mov	w28, #2
	mov	w24, #240
	str	x8, [sp, #24]
	add	x8, x19, #416
	str	wzr, [sp, #108]
	str	wzr, [sp, #84]
	str	x8, [sp, #16]
	//APP
	mrs	x8, SP_EL0
	//NO_APP
	stp	x20, x8, [sp, #88]
	mov	w8, #1
	str	x0, [x19, #1776]
	stp	xzr, x9, [sp, #56]
	stp	w8, wzr, [sp, #72]
	mov	w8, #1
	str	x19, [sp, #120]
	str	w8, [sp, #144]
	b	.LBB15_4
.LBB15_1:
	ldrsw	x8, [x19, #184]
	mov	w2, #2
	ldr	x1, [sp, #128]
	add	x8, x19, x8, lsl #3
	ldr	x0, [x8, #1840]
	bl	get_full_or_part_data
.LBB15_2:
	ldr	x8, [sp, #96]
	str	wzr, [x8, #48]
	//APP
	dmb	ish
	//NO_APP
.LBB15_3:
	bl	schedule
	mov	w8, #1
	str	w8, [sp, #108]
.LBB15_4:
	adrp	x0, ebc_assist_finished_flag_sem
	add	x0, x0, :lo12:ebc_assist_finished_flag_sem
	bl	down
	tbz	w22, #0, .LBB15_6
	ldrb	w8, [x23, #119]
	cbz	w8, .LBB15_30
.LBB15_6:
	ldr	w8, [sp, #108]
	tbz	w8, #0, .LBB15_34
.LBB15_7:
	ldrb	w8, [x19, #1864]
	cbz	w8, .LBB15_13
	add	x0, sp, #152
	mov	w1, wzr
	stp	xzr, xzr, [sp, #176]
	stp	xzr, xzr, [sp, #160]
	str	xzr, [sp, #152]
	bl	init_wait_entry
.LBB15_9:
	adrp	x0, ebc_flip_wq
	add	x1, sp, #152
	add	x0, x0, :lo12:ebc_flip_wq
	mov	w2, #1
	bl	prepare_to_wait_event
	ldrb	w8, [x19, #1864]
	cbz	w8, .LBB15_12
	cbnz	x0, .LBB15_13
	bl	schedule
	b	.LBB15_9
.LBB15_12:
	adrp	x0, ebc_flip_wq
	add	x1, sp, #152
	add	x0, x0, :lo12:ebc_flip_wq
	bl	finish_wait
.LBB15_13:
	ldr	w8, [x20]
	cmp	w8, #2
	b.ge	.LBB15_84
.LBB15_14:
	bl	ebc_power_on
	ldr	w8, [x23, #8]
	cmp	w8, #1
	b.ne	.LBB15_24
	ldr	w8, [x19, #1872]
	strb	w27, [x19, #1864]
	ldr	x9, [x19, #1616]
	ldp	w20, w22, [x19, #188]
	str	w8, [sp, #80]
	ldr	w8, [x19, #2088]
	ldr	x21, [x19, #1624]
	str	x9, [sp, #112]
	ldr	x28, [x19, #1696]
	ldr	x9, [x19, #1688]
	cmp	w8, #2
	str	x9, [sp, #136]
	b.ge	.LBB15_342
.LBB15_16:
	ldr	x8, [x19, #1760]
	mul	w26, w22, w20
	mov	x0, x21
	mov	x2, x26
	ldr	x1, [x8, #8]
	bl	memcpy
	ldr	x8, [x19, #1768]
	mov	x0, x28
	mov	x2, x26
	ldr	x1, [x8, #8]
	bl	memcpy
	ldrb	w8, [x23, #128]
	tbz	w8, #7, .LBB15_18
	add	x0, sp, #152
	mov	w1, wzr
	mov	w2, #1024
	bl	memset
	ldp	w3, w4, [x19, #188]
	adrp	x2, .L.str.135
	add	x0, sp, #152
	mov	w1, #1024
	add	x2, x2, :lo12:.L.str.135
	bl	snprintf
	ldr	w3, [x19, #520]
	add	x0, sp, #152
	mov	x1, x21
	mov	x2, x26
	bl	write_buffer_to_file
	ldp	w3, w4, [x19, #188]
	adrp	x2, .L.str.136
	add	x0, sp, #152
	mov	w1, #1024
	add	x2, x2, :lo12:.L.str.136
	bl	snprintf
	ldr	w3, [x19, #520]
	add	x0, sp, #152
	mov	x1, x28
	mov	x2, x26
	bl	write_buffer_to_file
.LBB15_18:
	ldp	w21, w22, [x19, #244]
	ldrb	w8, [x23, #1]
	ldr	w25, [x19, #252]
	ldr	x20, [sp, #88]
	cbz	w8, .LBB15_20
	ldr	x0, [x19, #120]
	ldr	w8, [x19, #1800]
	ldr	x1, [sp, #64]
	lsl	w2, w8, #6
	ldr	x8, [x0, #208]
	blr	x8
	strb	wzr, [x23, #1]
.LBB15_20:
	ldrb	w8, [x23, #134]
	cbz	w8, .LBB15_23
	adrp	x8, global_ebc
	ldr	w9, [x19, #1800]
	str	w21, [sp, #52]
	mov	w21, w25
	mov	w25, w22
	ldr	x22, [sp, #24]
	ldr	x8, [x8, :lo12:global_ebc]
	sbfiz	w2, w9, #6, #24
	mov	x1, x22
	ldr	x0, [x8, #8]
	lsl	w8, w9, #8
	sxtw	x8, w8
	str	x8, [sp, #40]
	ldr	x8, [x0, #216]
	blr	x8
	ldr	x20, [sp, #128]
	ldr	x28, [sp, #64]
	mov	x0, x20
	mov	x1, x28
	bl	ebc_dump_lut_data
	mov	x0, x20
	mov	x1, x22
	ldr	x20, [sp, #88]
	bl	ebc_dump_lut_data
	mov	x0, x28
	mov	x1, x22
	ldr	x2, [sp, #40]
	mov	w22, w25
	mov	w25, w21
	ldr	w21, [sp, #52]
	bl	bcmp
	cbz	w0, .LBB15_23
	ldr	w8, [x20]
	tbz	w8, #31, .LBB15_425
.LBB15_23:
	add	w8, w22, w21
	ldr	w9, [sp, #80]
	add	w21, w8, w25
	ldr	x25, [sp, #112]
	ldr	x0, [x19, #112]
	mov	x2, x26
	mov	w3, #1
	cmp	w9, #2
	mov	x1, x25
	cset	w28, eq
	bl	dma_sync_single_for_device
	ldr	x22, [sp, #136]
	mov	x2, x26
	ldr	x0, [x19, #112]
	mov	w3, #1
	mov	x1, x22
	bl	dma_sync_single_for_device
	ldr	x0, [x19, #120]
	mov	w1, #4
	ldr	x8, [x0, #224]
	blr	x8
	ldr	x0, [x19, #120]
	mov	w1, w28
	mov	w2, #1
	mov	w3, wzr
	mov	w4, wzr
	ldr	x8, [x0, #184]
	blr	x8
	ldr	x0, [x19, #120]
	mov	w1, w25
	mov	w2, w22
	ldr	x8, [x0, #192]
	blr	x8
	ldr	x0, [x19, #120]
	mov	w1, w21
	mov	w2, wzr
	ldr	x8, [x0, #248]
	blr	x8
	ldr	x0, [x19, #120]
	ldr	w1, [x23, #12]
	ldr	x8, [x0, #232]
	blr	x8
	mov	w8, #257
	str	wzr, [x23, #24]
	strb	w27, [x23, #118]
	mov	w28, #2
	strh	w8, [x23, #116]
	b	.LBB15_33
.LBB15_24:
	ldr	x0, [sp, #128]
	mov	w1, #128
	bl	ebc_dump_debug_buffers
	ldr	w8, [x19, #2088]
	strb	w27, [x19, #1864]
	ldr	w21, [x19, #184]
	cmp	w8, #2
	b.ge	.LBB15_343
	mov	w8, w21
.LBB15_26:
	ldp	w10, w22, [x19, #244]
	mov	w12, #24
	sub	w9, w27, w8
	ldr	w8, [x19, #280]
	sxtw	x26, w21
	ldr	w25, [x19, #252]
	str	w9, [x19, #184]
	cbz	w8, .LBB15_28
	str	w10, [sp, #136]
	ldr	w11, [x19, #276]
	ldp	w9, w10, [x19, #188]
	madd	x20, x26, x12, x19
	mul	w12, w9, w8
	sub	w10, w10, w11
	add	w8, w11, w8
	mul	w11, w11, w9
	mul	w10, w10, w9
	lsr	w21, w12, #2
	mul	w8, w8, w9
	ldr	x9, [x20, #136]
	lsr	w28, w11, #2
	lsr	w2, w10, #2
	lsr	w8, w8, #2
	add	x0, x9, x8
	add	x1, x9, x28
	bl	memmove
	ldr	x8, [x20, #136]
	mov	w1, wzr
	mov	x2, x21
	ldr	x20, [sp, #88]
	add	x0, x8, x28
	bl	memset
	ldr	w10, [sp, #136]
	mov	w12, #24
.LBB15_28:
	ldr	x0, [x19, #112]!
	madd	x26, x26, x12, x19
	ldrsw	x2, [x19, #396]
	mov	w3, #1
	add	w8, w22, w10
	add	w21, w8, w25
	ldr	x1, [x26, #32]
	bl	dma_sync_single_for_device
	ldr	x0, [x19, #8]
	mov	w1, wzr
	mov	w2, wzr
	mov	w3, wzr
	mov	w4, wzr
	ldr	x8, [x0, #184]
	blr	x8
	ldr	x0, [x19, #8]
	mov	w2, wzr
	ldr	w1, [x26, #32]
	ldr	x8, [x0, #192]
	blr	x8
	ldr	x0, [x19, #8]
	mov	w1, w21
	mov	w2, wzr
	ldr	x8, [x0, #248]
	blr	x8
	ldr	x0, [x19, #8]
	mov	w1, #1
	ldr	x8, [x0, #232]
	blr	x8
	ldrb	w8, [x23, #89]
	cbz	w8, .LBB15_31
	ldr	w8, [x23, #104]
	mov	w28, #2
	ldr	x19, [sp, #120]
	add	w8, w8, #1
	str	w8, [x23, #104]
	b	.LBB15_33
.LBB15_30:
	ldrsw	x8, [x19, #184]
	add	x10, x19, #1840
	ldrsw	x2, [x19, #508]
	sub	w9, w27, w8
	ldr	x1, [x10, x8, lsl #3]
	ldr	x0, [x10, w9, sxtw #3]
	bl	memcpy
	ldr	w8, [sp, #108]
	tbnz	w8, #0, .LBB15_7
	b	.LBB15_34
.LBB15_31:
	ldr	w8, [x23, #24]
	mov	w28, #2
	ldr	x19, [sp, #120]
	tbnz	w8, #31, .LBB15_33
	sub	w8, w8, #1
	str	w8, [x23, #24]
.LBB15_33:
	ldr	w8, [x19, #520]
	add	w8, w8, #1
	str	w8, [x19, #520]
.LBB15_34:
	ldrb	w8, [x19, #1872]
	tbz	w8, #3, .LBB15_55
	ldr	w8, [x23, #72]
	cbnz	w8, .LBB15_55
	ldrb	w8, [x23, #64]
	tbz	w8, #0, .LBB15_55
	adrp	x8, global_ebc
	ldr	x10, [x8, :lo12:global_ebc]
	ldr	w8, [x10, #192]
	cmp	w8, #1
	b.lt	.LBB15_50
	ldr	w10, [x10, #188]
	mov	w14, wzr
	mov	w9, wzr
	ldr	x11, [x19, #1552]
	ldr	x12, [x19, #1480]
	sub	w16, w10, #1
	ldr	x13, [x19, #1408]
	ldr	x15, [x19, #1336]
	add	x16, x16, #1
	ldr	x17, [x19, #1264]
	b	.LBB15_41
.LBB15_39:
	add	x17, x17, x16
.LBB15_40:
	add	w9, w9, #1
	cmp	w9, w8
	b.eq	.LBB15_51
.LBB15_41:
	cmp	w10, #1
	b.lt	.LBB15_40
	mov	w0, w10
	mov	x1, x17
	b	.LBB15_46
.LBB15_43:
	mov	w3, #248
.LBB15_44:
	and	w14, w2, #0xfc
	strb	w14, [x13]
	mov	w14, #4
	strb	wzr, [x12]
	strb	w3, [x15]
	strb	w28, [x11]
.LBB15_45:
	add	x1, x1, #1
	add	x15, x15, #1
	add	x13, x13, #1
	add	x12, x12, #1
	add	x11, x11, #1
	subs	w0, w0, #1
	b.eq	.LBB15_39
.LBB15_46:
	ldrb	w2, [x1]
	ldrb	w3, [x15]
	cmp	w2, w3
	b.ne	.LBB15_45
	ldrb	w2, [x13]
	tbnz	w2, #0, .LBB15_43
	tbz	w2, #1, .LBB15_45
	mov	w3, #232
	b	.LBB15_44
.LBB15_50:
	mov	w14, wzr
.LBB15_51:
	ldrb	w8, [x23, #123]
	ldrb	w9, [x23, #122]
	orr	w10, w8, w14
	orr	w9, w9, w14
	strb	w10, [x23, #123]
	strb	w9, [x23, #122]
	cbz	w14, .LBB15_54
	ldr	w8, [x20]
	cmp	w8, #0
	b.le	.LBB15_55
	adrp	x1, .L.str.158
	add	x1, x1, :lo12:.L.str.158
	b	.LBB15_426
.LBB15_54:
	orr	w8, w9, w8
	adrp	x10, .L.str.161
	cmp	w8, #0
	adrp	x8, .L.str.160
	ldr	w9, [x20]
	add	x8, x8, :lo12:.L.str.160
	add	x10, x10, :lo12:.L.str.161
	csel	x1, x10, x8, eq
	cmp	w9, #1
	b.ge	.LBB15_426
.LBB15_55:
	ldr	x8, [sp, #96]
	str	w28, [x8, #48]
	//APP
	dmb	ish
	//NO_APP
	ldrb	w8, [x23, #122]
	ldrb	w9, [x23, #123]
	orr	w8, w9, w8
	cbz	w8, .LBB15_60
	str	wzr, [sp, #112]
	ldrb	w9, [x23, #89]
	cbz	w9, .LBB15_61
.LBB15_57:
	ldrb	w10, [x23, #116]
	cbz	w10, .LBB15_62
	ldrb	w10, [x23, #117]
	cbz	w10, .LBB15_62
.LBB15_59:
	mov	w22, #1
	mov	w10, #257
	str	wzr, [x23, #24]
	strh	w10, [x23, #116]
	strb	w22, [x23, #118]
	strb	w8, [x23, #124]
	cbnz	w8, .LBB15_64
	b	.LBB15_63
.LBB15_60:
	ldrb	w9, [x19, #2078]
	cmp	w9, #0
	cset	w9, eq
	str	w9, [sp, #112]
	ldrb	w9, [x23, #89]
	cbnz	w9, .LBB15_57
.LBB15_61:
	ldr	w10, [x23, #24]
	cmp	w10, #0
	b.le	.LBB15_59
.LBB15_62:
	mov	w22, wzr
	strb	w8, [x23, #124]
	cbnz	w8, .LBB15_64
.LBB15_63:
	ldrb	w10, [x19, #2078]
	cbz	w10, .LBB15_74
.LBB15_64:
	str	wzr, [sp, #136]
.LBB15_65:
	ldr	w9, [x20]
	cmp	w9, #1
	b.gt	.LBB15_80
.LBB15_66:
	bl	ebc_get_osd_list_enum_num
	cmp	w0, #0
	mov	w25, w0
	cset	w21, ne
	strb	w21, [x19, #2077]
	bl	ebc_get_dsp_list_enum_num
	mov	w26, w0
	strb	wzr, [x19, #2076]
	cbz	w0, .LBB15_90
	ldr	w8, [sp, #136]
	tbnz	w8, #0, .LBB15_69
	ldrb	w8, [x19, #1872]
	tbz	w8, #3, .LBB15_95
.LBB15_69:
	bl	ebc_dsp_buf_get
	cbz	x0, .LBB15_90
	ldrb	w8, [x23, #120]
	mov	x19, x20
	ldrb	w9, [x23, #89]
	add	x28, x0, #32
	ldr	w20, [x23, #40]
	mov	x2, x28
	cmp	w8, #0
	ldrb	w10, [x23, #101]
	cset	w8, ne
	ldr	x0, [sp, #128]
	cmp	w20, #0
	ldr	w1, [sp, #76]
	cset	w3, gt
	ldr	w6, [sp, #112]
	bfi	w21, w8, #1, #1
	ubfiz	w8, w9, #1, #7
	orr	w4, w8, w10
	mov	w5, w21
	stp	w3, w21, [sp, #56]
	str	w4, [sp, #84]
	bl	get_ebc_mode_and_fix_buf_mode
	ldr	w8, [x19]
	mov	w21, w0
	cmp	w8, #2
	b.ge	.LBB15_85
	tbnz	w21, #3, .LBB15_86
.LBB15_72:
	ldr	x19, [sp, #120]
	ldr	x20, [sp, #88]
	ldrb	w8, [x19, #1872]
	tbnz	w8, #3, .LBB15_77
	ldr	w8, [x28]
	ldr	w9, [sp, #76]
	cmp	w9, w8
	b.eq	.LBB15_88
	b	.LBB15_92
.LBB15_74:
	cbz	w9, .LBB15_81
	ldrb	w9, [x23, #116]
	cbz	w9, .LBB15_64
	ldrb	w9, [x23, #117]
	cbnz	w9, .LBB15_82
	b	.LBB15_64
.LBB15_77:
	ldr	w8, [sp, #136]
	cbz	w8, .LBB15_83
	ldr	w8, [x23, #76]
	mov	w28, #2
	cbnz	w8, .LBB15_94
.LBB15_79:
	strb	w27, [x19, #2076]
	b	.LBB15_91
.LBB15_80:
	ldr	w9, [sp, #136]
	adrp	x10, .L.str.112
	ldr	w11, [sp, #112]
	add	x10, x10, :lo12:.L.str.112
	adrp	x1, .L.str.119
	adrp	x2, .L.str.118
	cmp	w9, #0
	adrp	x9, .L.str.113
	add	x9, x9, :lo12:.L.str.113
	add	x1, x1, :lo12:.L.str.119
	csel	x3, x10, x9, ne
	cmp	w22, #0
	csel	x4, x10, x9, ne
	cmp	w11, #0
	csel	x5, x10, x9, ne
	tst	w8, #0x4
	ldr	x8, [sp, #128]
	csel	x6, x10, x9, eq
	add	x2, x2, :lo12:.L.str.118
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_66
.LBB15_81:
	ldr	w9, [x23, #24]
	cmp	w9, #1
	b.ge	.LBB15_64
.LBB15_82:
	mov	w9, #257
	mov	w10, #1
	str	wzr, [x23, #24]
	strh	w9, [x23, #116]
	mov	w9, #1
	strb	w10, [x23, #118]
	str	w9, [sp, #136]
	b	.LBB15_65
.LBB15_83:
	mov	w28, #2
	b	.LBB15_95
.LBB15_84:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.117
	adrp	x2, .L.str.118
	add	x1, x1, :lo12:.L.str.117
	add	x2, x2, :lo12:.L.str.118
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_14
.LBB15_85:
	ldr	x8, [sp, #128]
	cmp	w20, #0
	adrp	x1, .L.str.120
	adrp	x2, .L.str.118
	cset	w3, gt
	ldr	w6, [x28]
	ldr	x0, [x8]
	add	x1, x1, :lo12:.L.str.120
	add	x2, x2, :lo12:.L.str.118
	ldr	w4, [sp, #84]
	ldr	w5, [sp, #60]
	mov	w7, w21
	bl	_dev_info
	tbz	w21, #3, .LBB15_72
.LBB15_86:
	ldr	w8, [x28]
	ldr	w9, [sp, #76]
	ldr	x19, [sp, #120]
	ldr	x20, [sp, #88]
	cmp	w9, w8
	b.ne	.LBB15_92
	ldrb	w8, [x19, #1872]
	tbnz	w8, #3, .LBB15_173
.LBB15_88:
	mov	w28, #2
	cbz	w22, .LBB15_90
.LBB15_89:
	strb	w27, [x19, #2076]
.LBB15_90:
	ldr	w8, [sp, #136]
	cbz	w8, .LBB15_95
.LBB15_91:
	mov	w8, #1
	str	wzr, [x23, #68]
	str	w8, [sp, #72]
	mov	w8, #1
	str	w8, [sp, #144]
	b	.LBB15_97
.LBB15_92:
	mov	w28, #2
	ldr	w8, [sp, #136]
	cbz	w8, .LBB15_95
	ldr	w8, [x23, #76]
	cbz	w8, .LBB15_79
.LBB15_94:
	str	w28, [x23, #76]
	b	.LBB15_91
.LBB15_95:
	ldp	w8, w10, [x23, #68]
	ldr	w9, [x23, #56]
	add	w11, w8, #1
	add	w10, w10, #1
	cmp	w11, w9
	ldr	w9, [x23, #12]
	csinc	w8, wzr, w8, ge
	cmp	w10, w9
	stp	w8, w10, [x23, #68]
	b.lt	.LBB15_98
	ldrb	w8, [x19, #2076]
	cbnz	w8, .LBB15_98
.LBB15_97:
	str	wzr, [x23, #72]
.LBB15_98:
	ldr	w8, [x20]
	cmp	w8, #2
	b.ge	.LBB15_142
.LBB15_99:
	ldrb	w8, [x23, #122]
	ldrb	w9, [x23, #123]
	orr	w8, w9, w8
	tst	w8, #0xff
	strb	w8, [x23, #124]
	b.ne	.LBB15_101
	ldrb	w8, [x19, #2078]
	cbz	w8, .LBB15_123
.LBB15_101:
	bl	ebc_power_on
	ldrb	w8, [x19, #2077]
	cbz	w8, .LBB15_219
	ldr	w8, [x19, #516]
	ldr	w22, [x19, #512]
	add	w9, w8, #7
	cmp	w8, #0
	csel	w26, w9, w8, lt
	ldr	w8, [sp, #144]
	tbz	w8, #0, .LBB15_104
	mov	x0, x19
	mov	w1, #1
	mov	w2, #10
	bl	ebc_lut_update
	ldr	w8, [x19, #1804]
	str	w8, [x23, #20]
.LBB15_104:
	bl	ebc_get_osd_list_enum_num
	cbz	w0, .LBB15_116
	str	w26, [sp, #80]
	mov	x25, xzr
	str	w22, [sp, #144]
	mov	w21, #-1
	mov	w22, #-1
	mov	w26, #-1
	mov	w28, #-1
	b	.LBB15_108
.LBB15_106:
	cmp	w8, w21
	csel	w21, w8, w21, gt
.LBB15_107:
	bl	ebc_get_osd_list_enum_num
	cbz	w0, .LBB15_113
.LBB15_108:
	cbz	x25, .LBB15_110
	mov	x0, x25
	bl	ebc_buf_release
.LBB15_110:
	bl	ebc_osd_buf_pop_get
	mov	x25, x0
	cbz	x0, .LBB15_107
	ldp	w8, w9, [x25, #40]
	cmp	w8, w28
	csel	w11, w8, w28, lt
	cmp	w28, #0
	csel	w28, w11, w8, ge
	ldp	w10, w8, [x25, #48]
	cmp	w10, w26
	csel	w11, w10, w26, gt
	cmp	w26, #0
	csel	w26, w11, w10, ge
	cmp	w9, w22
	csel	w10, w9, w22, lt
	cmp	w22, #0
	csel	w22, w10, w9, ge
	tbz	w21, #31, .LBB15_106
	mov	w21, w8
	b	.LBB15_107
.LBB15_113:
	cbz	x25, .LBB15_115
	stp	w28, w22, [x25, #40]
	stp	w26, w21, [x25, #48]
.LBB15_115:
	ldr	w22, [sp, #144]
	ldr	w26, [sp, #80]
	b	.LBB15_117
.LBB15_116:
	mov	x25, xzr
.LBB15_117:
	ldrb	w8, [x19, #1872]
	mov	w9, #9
	tst	w8, w9
	b.ne	.LBB15_180
	ldr	w8, [sp, #136]
	tbz	w8, #0, .LBB15_126
	ldr	w21, [x19, #504]
	ldr	x8, [x19, #1768]
	ldr	x0, [x19, #1336]
	sxtw	x2, w21
	add	w9, w21, #7
	ldr	x1, [x8, #8]
	cmp	w21, #0
	csel	w20, w9, w21, lt
	bl	memcpy
	ldrb	w8, [x19, #1872]
	tbnz	w8, #3, .LBB15_143
	cmp	w21, #8
	b.lt	.LBB15_146
	ldr	x8, [sp, #120]
	asr	w9, w20, #3
	ldr	x10, [x8, #1768]
	ldr	x8, [x8, #1264]
	ldr	x10, [x10, #8]
.LBB15_122:
	ldr	x11, [x10], #8
	subs	w9, w9, #1
	and	x11, x11, #0xf8f8f8f8f8f8f8f8
	str	x11, [x8], #8
	b.ne	.LBB15_122
	b	.LBB15_146
.LBB15_123:
	ldrb	w8, [x23, #89]
	cbz	w8, .LBB15_148
	ldrb	w8, [x23, #116]
	cbz	w8, .LBB15_101
	ldrb	w8, [x23, #117]
	cbnz	w8, .LBB15_149
	b	.LBB15_101
.LBB15_126:
	ldr	w13, [x19, #516]
	str	w26, [sp, #80]
	ldr	x8, [x19, #1760]
	str	w22, [sp, #144]
	ldr	x9, [x19, #1768]
	add	w10, w13, #7
	ldr	w11, [x19, #2088]
	cmp	w13, #0
	ldr	w12, [x19, #512]
	ldr	x21, [x19, #1336]
	str	w13, [sp, #40]
	ldr	x22, [x19, #1264]
	csel	w19, w10, w13, lt
	ldr	x26, [x8, #8]
	cmp	w11, #1
	ldr	x20, [x9, #8]
	b.gt	.LBB15_424
.LBB15_127:
	asr	w8, w19, #3
	str	w12, [sp, #52]
	mul	w28, w8, w12
	str	x8, [sp, #32]
	cmp	w28, #1
	b.lt	.LBB15_130
	mov	w8, w28
.LBB15_129:
	ldr	x9, [x20], #8
	subs	w8, w8, #1
	and	x10, x9, #0xf8f8f8f8f8f8f8f8
	and	x9, x9, #0x404040404040404
	str	x10, [x22], #8
	ldr	x10, [x26], #8
	orr	x9, x10, x9
	str	x9, [x21], #8
	b.ne	.LBB15_129
.LBB15_130:
	ldr	x19, [sp, #120]
	mov	w1, wzr
	ldr	x0, [x19, #1552]
	ldrsw	x2, [x19, #504]
	bl	memset
	ldrb	w8, [x23, #89]
	cbz	w8, .LBB15_152
	ldr	w8, [x23, #104]
	mov	x1, #-1
	ldr	x20, [sp, #88]
	ldr	w22, [sp, #144]
	ldr	w26, [sp, #80]
	cbz	w8, .LBB15_174
	ldr	w2, [sp, #52]
	ldr	w3, [sp, #40]
	ldr	x4, [sp, #32]
	cmp	w2, #1
	b.lt	.LBB15_175
	mov	w8, wzr
	ldr	x9, [x19, #1480]
	b	.LBB15_136
.LBB15_134:
	add	x9, x9, x10
.LBB15_135:
	add	w8, w8, #1
	cmp	w8, w2
	b.eq	.LBB15_175
.LBB15_136:
	cmp	w3, #8
	b.lt	.LBB15_135
	mov	x10, xzr
	mov	x11, x4
	b	.LBB15_140
.LBB15_138:
	ldr	w13, [x19, #516]
	asr	w13, w13, #1
	mul	w13, w13, w8
	add	x13, x12, w13, sxtw #1
	ldp	w14, w12, [x23, #92]
	ldrh	w15, [x13, x10]
	cmp	w12, #10
	csinc	w14, w14, wzr, eq
	sdiv	w12, w15, w14
	ldr	w15, [x23, #104]
	sub	w15, w15, w12
	add	x12, x9, x10
	cmp	w15, #255
	csinv	w16, w15, wzr, lo
	cmp	w15, #0
	csel	w15, wzr, w16, lt
	asr	w16, w10, #1
	sbfiz	x16, x16, #1, #32
	strb	w15, [x12]
	ldrh	w15, [x13, x16]
	ldr	w17, [x23, #104]
	sdiv	w15, w15, w14
	sub	w15, w17, w15
	cmp	w15, #255
	csinv	w17, w15, wzr, lo
	cmp	w15, #0
	csel	w15, wzr, w17, lt
	orr	x17, x16, #0x2
	strb	w15, [x12, #1]
	ldrh	w15, [x13, x17]
	ldr	w0, [x23, #104]
	sdiv	w15, w15, w14
	sub	w15, w0, w15
	cmp	w15, #255
	csinv	w0, w15, wzr, lo
	cmp	w15, #0
	csel	w15, wzr, w0, lt
	strb	w15, [x12, #2]
	ldrh	w15, [x13, x17]
	ldr	w17, [x23, #104]
	sdiv	w15, w15, w14
	sub	w15, w17, w15
	cmp	w15, #255
	csinv	w17, w15, wzr, lo
	cmp	w15, #0
	csel	w15, wzr, w17, lt
	orr	x17, x16, #0x4
	orr	x16, x16, #0x6
	strb	w15, [x12, #3]
	ldrh	w15, [x13, x17]
	ldr	w0, [x23, #104]
	sdiv	w15, w15, w14
	sub	w15, w0, w15
	cmp	w15, #255
	csinv	w0, w15, wzr, lo
	cmp	w15, #0
	csel	w15, wzr, w0, lt
	strb	w15, [x12, #4]
	ldrh	w15, [x13, x17]
	ldr	w17, [x23, #104]
	sdiv	w15, w15, w14
	sub	w15, w17, w15
	cmp	w15, #255
	csinv	w17, w15, wzr, lo
	cmp	w15, #0
	csel	w15, wzr, w17, lt
	strb	w15, [x12, #5]
	ldrh	w15, [x13, x16]
	ldr	w17, [x23, #104]
	sdiv	w15, w15, w14
	sub	w15, w17, w15
	cmp	w15, #255
	csinv	w17, w15, wzr, lo
	cmp	w15, #0
	csel	w15, wzr, w17, lt
	strb	w15, [x12, #6]
	ldrh	w13, [x13, x16]
	sdiv	w13, w13, w14
	ldr	w14, [x23, #104]
	sub	w13, w14, w13
	cmp	w13, #255
	csinv	w14, w13, wzr, lo
	cmp	w13, #0
	csel	w13, wzr, w14, lt
	strb	w13, [x12, #7]
.LBB15_139:
	subs	x11, x11, #1
	add	x10, x10, #8
	b.eq	.LBB15_134
.LBB15_140:
	ldr	x12, [x19, #1192]
	cbnz	x12, .LBB15_138
	str	x1, [x9, x10]
	b	.LBB15_139
.LBB15_142:
	ldrb	w8, [x19, #2077]
	adrp	x10, .L.str.113
	adrp	x11, .L.str.112
	cmp	w25, #0
	ldrb	w9, [x19, #2076]
	add	x10, x10, :lo12:.L.str.113
	add	x11, x11, :lo12:.L.str.112
	adrp	x1, .L.str.121
	csel	x3, x10, x11, eq
	cmp	w8, #0
	csel	x4, x10, x11, eq
	cmp	w26, #0
	csel	x5, x10, x11, eq
	cmp	w9, #0
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	csel	x6, x10, x11, eq
	add	x1, x1, :lo12:.L.str.121
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB15_99
.LBB15_143:
	ldr	w8, [x19, #504]
	cmp	w8, #1
	b.lt	.LBB15_146
	ldr	x9, [sp, #120]
	mov	x8, xzr
	ldr	x10, [x9, #1760]
	ldr	x9, [x9, #1264]
	ldr	x10, [x10, #8]
.LBB15_145:
	ldrb	w11, [x10, x8]
	and	w12, w11, #0xf0
	tst	w11, #0x8
	csel	w11, w12, w24, eq
	strb	w11, [x9, x8]
	ldr	x11, [sp, #120]
	add	x8, x8, #1
	ldr	w11, [x11, #504]
	cmp	w8, w11
	b.lt	.LBB15_145
.LBB15_146:
	ldr	x19, [sp, #120]
	mov	w1, wzr
	ldr	x0, [x19, #1552]
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	x0, [x19, #1480]
	mov	w1, wzr
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	w8, [x19, #2088]
	ldr	x20, [sp, #88]
	cmp	w8, #1
	b.le	.LBB15_180
	ldr	w8, [x19, #1872]
	adrp	x9, .L.str.178
	add	x9, x9, :lo12:.L.str.178
	adrp	x1, .L.str.176
	adrp	x2, .L.str.174
	ldr	x0, [x19, #304]
	tst	w8, #0x2
	adrp	x8, .L.str.177
	add	x8, x8, :lo12:.L.str.177
	add	x1, x1, :lo12:.L.str.176
	csel	x3, x9, x8, eq
	add	x2, x2, :lo12:.L.str.174
	bl	_dev_info
	b	.LBB15_180
.LBB15_148:
	ldr	w8, [x23, #24]
	cmp	w8, #0
	b.gt	.LBB15_101
.LBB15_149:
	ldrb	w8, [x19, #2076]
	mov	w9, #257
	str	wzr, [x23, #24]
	strb	w27, [x23, #118]
	strh	w9, [x23, #116]
	cbnz	w8, .LBB15_101
	ldrb	w8, [x19, #2077]
	cbnz	w8, .LBB15_101
	mov	w22, wzr
	b	.LBB15_350
.LBB15_152:
	ldrb	w8, [x19, #1872]
	ldr	x20, [sp, #88]
	ldr	w22, [sp, #144]
	ldr	w26, [sp, #80]
	tbnz	w8, #2, .LBB15_239
	ldr	x11, [x19, #1480]
	cmp	w28, #1
	ldr	w8, [x23, #12]
	ldr	w9, [x23, #24]
	ldr	x12, [x19, #1336]
	ldr	x10, [x19, #1264]
	str	xzr, [x11]
	b.lt	.LBB15_346
	sub	w8, w8, w9
	add	x9, x12, #3
	add	x10, x10, #3
	add	x11, x11, #3
	mov	w12, w28
	b	.LBB15_156
.LBB15_155:
	subs	w12, w12, #1
	add	x9, x9, #8
	add	x10, x10, #8
	add	x11, x11, #8
	b.eq	.LBB15_175
.LBB15_156:
	ldur	x13, [x9, #-3]
	ldur	x14, [x10, #-3]
	cmp	x13, x14
	b.eq	.LBB15_155
	and	w15, w13, #0xff
	cmp	w15, w14, uxtb
	b.ne	.LBB15_159
	ubfx	w14, w14, #8, #8
	ubfx	w13, w13, #8, #8
	cmp	w13, w14
	b.ne	.LBB15_160
	b	.LBB15_161
.LBB15_159:
	sturb	w8, [x11, #-3]
	ldurb	w13, [x9, #-2]
	ldurb	w14, [x10, #-2]
	cmp	w13, w14
	b.eq	.LBB15_161
.LBB15_160:
	sturb	w8, [x11, #-2]
.LBB15_161:
	ldurb	w13, [x9, #-1]
	ldurb	w14, [x10, #-1]
	cmp	w13, w14
	b.eq	.LBB15_163
	sturb	w8, [x11, #-1]
.LBB15_163:
	ldrb	w13, [x9]
	ldrb	w14, [x10]
	cmp	w13, w14
	b.eq	.LBB15_165
	strb	w8, [x11]
.LBB15_165:
	ldrb	w13, [x9, #1]
	ldrb	w14, [x10, #1]
	cmp	w13, w14
	b.eq	.LBB15_167
	strb	w8, [x11, #1]
.LBB15_167:
	ldrb	w13, [x9, #2]
	ldrb	w14, [x10, #2]
	cmp	w13, w14
	b.eq	.LBB15_169
	strb	w8, [x11, #2]
.LBB15_169:
	ldrb	w13, [x9, #3]
	ldrb	w14, [x10, #3]
	cmp	w13, w14
	b.eq	.LBB15_171
	strb	w8, [x11, #3]
.LBB15_171:
	ldrb	w13, [x9, #4]
	ldrb	w14, [x10, #4]
	cmp	w13, w14
	b.eq	.LBB15_155
	strb	w8, [x11, #4]
	b	.LBB15_155
.LBB15_173:
	ldr	w8, [x23, #68]
	mov	w28, #2
	cbnz	w8, .LBB15_90
	b	.LBB15_89
.LBB15_174:
	ldr	x0, [x19, #1480]
	mov	w1, wzr
	ldrsw	x2, [x19, #504]
	bl	memset
.LBB15_175:
	ldrb	w8, [x19, #1872]
	tbz	w8, #2, .LBB15_180
.LBB15_176:
	cmp	w28, #1
	b.lt	.LBB15_179
	ldr	x8, [x19, #1264]
	ldr	x9, [x19, #1336]
.LBB15_178:
	ldr	x10, [x9]
	subs	w28, w28, #1
	orr	x10, x10, #0x404040404040404
	str	x10, [x9], #8
	ldr	x10, [x8]
	and	x10, x10, #0xfbfbfbfbfbfbfbfb
	str	x10, [x8], #8
	b.ne	.LBB15_178
.LBB15_179:
	mov	w8, #3
	str	w8, [x19, #1872]
.LBB15_180:
	ldr	w8, [x19, #1872]
	orr	w8, w8, #0x1
	str	w8, [x19, #1872]
	ldp	w9, w8, [x25, #40]
	ldp	w10, w13, [x25, #48]
	cmp	w9, #0
	add	w14, w9, #7
	add	w11, w10, #7
	csel	w12, w14, w9, lt
	cmp	w10, #0
	csel	w9, w11, w10, lt
	asr	w10, w26, #3
	asr	w9, w9, #3
	sub	w15, w10, #1
	add	w11, w9, #1
	cmp	w11, w10
	sub	w11, w22, #1
	csinc	w9, w15, w9, ge
	cmp	w13, w22
	csel	w10, w13, w11, lt
	cmp	w14, #15
	b.hs	.LBB15_211
	ldr	w13, [x19, #516]
	add	w14, w13, #7
	cmp	w13, #0
	csel	w14, w14, w13, lt
	ldrb	w13, [x23, #120]
	asr	w14, w14, #3
	cmp	w9, w15
	b.ne	.LBB15_212
	cbnz	w8, .LBB15_212
	mov	w28, #2
	cmp	w10, w11
	b.ne	.LBB15_213
	mov	w22, wzr
	mov	w11, wzr
	cmp	w8, w10
	b.gt	.LBB15_214
.LBB15_185:
	asr	w12, w12, #3
	mul	w13, w14, w8
	ldr	x16, [x19, #1768]
	sxtw	x17, w12
	sxtw	x13, w13
	ldr	x15, [x19, #1480]
	sxtw	x3, w14
	ldr	x0, [x19, #1552]
	ldr	x14, [x19, #1336]
	str	x17, [sp, #144]
	ldr	x16, [x16, #8]
	add	x13, x17, x13
	ldr	x17, [x19, #1264]
	lsl	x13, x13, #3
	ldr	x1, [x25, #8]
	add	x14, x14, x13
	add	x15, x15, x13
	add	x16, x16, x13
	add	x17, x17, x13
	add	x0, x0, x13
	add	x1, x1, x13
	add	w13, w9, #1
	mov	w21, wzr
	sxtw	x2, w13
	lsl	x3, x3, #3
	str	w22, [sp, #80]
	b	.LBB15_187
.LBB15_186:
	add	w8, w8, #1
	add	x14, x14, x3
	add	x15, x15, x3
	add	x16, x16, x3
	add	x17, x17, x3
	add	x0, x0, x3
	add	x1, x1, x3
	cmp	w8, w10
	b.gt	.LBB15_215
.LBB15_187:
	cmp	w12, w9
	b.gt	.LBB15_186
	mov	x4, x1
	mov	x5, x0
	mov	x6, x17
	mov	x7, x16
	mov	x22, x15
	mov	x26, x14
	ldr	x28, [sp, #144]
	b	.LBB15_190
.LBB15_189:
	add	x28, x28, #1
	add	x26, x26, #8
	add	x22, x22, #8
	add	x7, x7, #8
	add	x6, x6, #8
	add	x5, x5, #8
	add	x4, x4, #8
	cmp	x28, x2
	b.eq	.LBB15_186
.LBB15_190:
	mov	x30, xzr
	b	.LBB15_193
.LBB15_191:
	strb	w19, [x6, x30]
	strb	wzr, [x22, x30]
.LBB15_192:
	add	x30, x30, #1
	cmp	x30, #8
	b.eq	.LBB15_189
.LBB15_193:
	ldrb	w20, [x4, x30]
	cmp	w20, #255
	b.ne	.LBB15_197
	ldrb	w13, [x6, x30]
	ldrb	w19, [x7, x30]
	cmp	w13, w19
	b.eq	.LBB15_192
	ldrb	w20, [x22, x30]
	orr	w11, w11, #0x1
	cbz	w20, .LBB15_191
	ldrb	w20, [x26, x30]
	cmp	w13, w20
	b.eq	.LBB15_191
	b	.LBB15_210
.LBB15_197:
	ldrb	w19, [x6, x30]
	orr	w11, w11, #0x3
	cmp	w19, w20
	b.ne	.LBB15_200
	ldrb	w13, [x26, x30]
	cmp	w20, w13
	b.eq	.LBB15_192
	ldrb	w13, [x22, x30]
	cbnz	w13, .LBB15_192
	b	.LBB15_209
.LBB15_200:
	ldrb	w13, [x22, x30]
	cbz	w13, .LBB15_202
	ldrb	w13, [x26, x30]
	cmp	w19, w13
	b.ne	.LBB15_205
.LBB15_202:
	strb	w20, [x6, x30]
	strb	wzr, [x22, x30]
	ldrb	w13, [x6, x30]
	cbz	w13, .LBB15_209
	cmp	w13, #240
	b.lo	.LBB15_192
	strb	w24, [x6, x30]
	strb	w27, [x5, x30]
	b	.LBB15_192
.LBB15_205:
	cmp	w19, #248
	b.ne	.LBB15_210
	cbnz	w20, .LBB15_210
	cmp	w13, #232
	b.lo	.LBB15_210
	strb	wzr, [x6, x30]
	strb	w24, [x26, x30]
	strb	wzr, [x22, x30]
.LBB15_209:
	strb	w27, [x5, x30]
	b	.LBB15_192
.LBB15_210:
	mov	w21, #1
	b	.LBB15_192
.LBB15_211:
	ldr	w11, [x19, #516]
	add	w13, w11, #7
	cmp	w11, #0
	csel	w11, w13, w11, lt
	ldrb	w13, [x23, #120]
	asr	w14, w11, #3
.LBB15_212:
	mov	w28, #2
.LBB15_213:
	mov	w22, #1
	mov	w11, w13
	cmp	w8, w10
	b.le	.LBB15_185
.LBB15_214:
	mov	w21, wzr
	b	.LBB15_216
.LBB15_215:
	ldrb	w13, [x23, #120]
	mov	w28, #2
	ldr	x19, [sp, #120]
	ldr	x20, [sp, #88]
	ldr	w22, [sp, #80]
.LBB15_216:
	and	w8, w11, #0xff
	and	w9, w13, #0x2
	cmp	w8, #1
	ccmp	w9, #0, #0, eq
	ldr	w9, [x20]
	csel	w8, wzr, w11, eq
	cmp	w9, #2
	strb	w8, [x23, #120]
	b.ge	.LBB15_220
	mov	x0, x25
	tbz	w21, #0, .LBB15_221
.LBB15_218:
	bl	ebc_add_to_osd_buf_list_head
	str	wzr, [sp, #144]
.LBB15_219:
	mov	w22, wzr
	ldrb	w8, [x19, #2076]
	cbnz	w8, .LBB15_222
	b	.LBB15_350
.LBB15_220:
	ldr	x9, [sp, #128]
	adrp	x10, .L.str.112
	ldp	w3, w5, [x25, #40]
	tst	w21, #0x1
	add	x10, x10, :lo12:.L.str.112
	ldr	x0, [x9]
	adrp	x9, .L.str.113
	add	x9, x9, :lo12:.L.str.113
	adrp	x1, .L.str.179
	ldp	w4, w6, [x25, #48]
	adrp	x2, .L.str.159
	csel	x7, x9, x10, ne
	and	w8, w8, #0xff
	add	x1, x1, :lo12:.L.str.179
	add	x2, x2, :lo12:.L.str.159
	str	w8, [sp]
	bl	_dev_info
	mov	x0, x25
	tbnz	w21, #0, .LBB15_218
.LBB15_221:
	bl	ebc_buf_release
	str	wzr, [sp, #144]
	ldrb	w8, [x19, #2076]
	cbz	w8, .LBB15_350
.LBB15_222:
	bl	ebc_dsp_buf_pop_get
	cbz	x0, .LBB15_350
	ldr	w8, [x20]
	mov	x21, x0
	cmp	w8, #2
	b.ge	.LBB15_238
	ldr	x0, [x19, #1760]
	cbz	x0, .LBB15_227
.LBB15_225:
	ldr	x8, [x19, #1768]
	cmp	x0, x8
	b.eq	.LBB15_228
	bl	ebc_buf_release
.LBB15_227:
	ldr	x8, [x19, #1768]
.LBB15_228:
	str	w22, [sp, #80]
	str	x8, [x19, #1760]
	str	x21, [x19, #1768]
	cbnz	x8, .LBB15_230
	str	x21, [x19, #1760]
.LBB15_230:
	add	x25, x21, #32
	ldr	x0, [sp, #128]
	ldp	w3, w5, [sp, #56]
	ldr	w1, [sp, #76]
	mov	x2, x25
	ldr	w4, [sp, #84]
	ldr	w6, [sp, #112]
	bl	get_ebc_mode_and_fix_buf_mode
	ldr	w8, [x21, #32]
	mov	w22, w0
	sub	w8, w8, #1
	cmp	w8, #20
	b.hi	.LBB15_237
	adrp	x11, .LJTI15_0
	mov	w2, wzr
	add	x11, x11, :lo12:.LJTI15_0
.Ltmp17:
	adr	x9, .Ltmp17
	ldrsw	x10, [x11, x8, lsl #2]
	add	x9, x9, x10
	br	x9
.LBB15_232:
	mov	w2, #5
	b	.LBB15_246
.LBB15_233:
	mov	w2, #6
	b	.LBB15_246
.LBB15_234:
	mov	w2, #8
	b	.LBB15_246
.LBB15_235:
	mov	w2, #7
	b	.LBB15_246
.LBB15_236:
	mov	w2, #1
	b	.LBB15_246
.LBB15_237:
	mov	w2, #3
	b	.LBB15_246
.LBB15_238:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.122
	adrp	x2, .L.str.118
	add	x1, x1, :lo12:.L.str.122
	add	x2, x2, :lo12:.L.str.118
	ldr	x0, [x8]
	bl	_dev_info
	ldr	x0, [x19, #1760]
	cbnz	x0, .LBB15_225
	b	.LBB15_227
.LBB15_239:
	ldr	w8, [x23, #12]
	ldr	w9, [x23, #24]
	ldr	x0, [x19, #1480]
	ldrsw	x2, [x19, #504]
	sub	w1, w8, w9
	bl	memset
	ldrb	w8, [x19, #1872]
	tbnz	w8, #2, .LBB15_176
	b	.LBB15_180
.LBB15_240:
	mov	w2, #10
	b	.LBB15_246
.LBB15_241:
	mov	w2, #4
	b	.LBB15_246
.LBB15_242:
	mov	w2, #14
	b	.LBB15_246
.LBB15_243:
	mov	w2, #13
	b	.LBB15_246
.LBB15_244:
	mov	w2, #2
	b	.LBB15_246
.LBB15_245:
	ldrb	w8, [x23, #88]
	mov	w9, #15
	cmp	w8, #0
	mov	w8, #3
	csel	w2, w8, w9, eq
.LBB15_246:
	ldr	w8, [sp, #72]
	str	w2, [x19, #1796]
	tbz	w8, #0, .LBB15_251
	ldp	w9, w10, [x23, #44]
	ldr	w8, [x23, #36]
	mov	x0, x19
	str	w8, [x23, #52]
	stp	w9, w10, [x23, #60]
	ldr	w1, [x25]
	bl	ebc_lut_update
	ldr	w8, [x19, #1800]
	ldr	w10, [x19, #1808]
	ldr	w9, [x23, #40]
	stp	w8, w10, [x23, #12]
	cbz	w9, .LBB15_250
	subs	w9, w9, #1
	b.lt	.LBB15_251
	sub	w10, w8, #1
	mul	w9, w9, w10
	mov	w10, #29127
	movk	w10, #50972, lsl #16
	smull	x9, w9, w10
	lsr	x10, x9, #63
	asr	x9, x9, #33
	add	w9, w9, w10
	add	w8, w9, w8
.LBB15_250:
	str	w8, [x23, #56]
.LBB15_251:
	ldr	w8, [x19, #1872]
	mov	w10, #9
	ldr	w9, [x25]
	tst	w22, w10
	str	w9, [sp, #76]
	and	w9, w8, w10
	b.eq	.LBB15_257
	cbnz	w9, .LBB15_260
	ldr	w26, [x19, #504]
	ldr	x8, [x19, #1760]
	ldr	x0, [x19, #1336]
	sxtw	x2, w26
	add	w9, w26, #7
	ldr	x1, [x8, #8]
	cmp	w26, #0
	csel	w9, w9, w26, lt
	asr	w21, w9, #3
	bl	memcpy
	tbnz	w22, #3, .LBB15_287
	cmp	w26, #8
	b.lt	.LBB15_290
	ldr	x9, [x19, #1768]
	mov	w10, w21
	ldr	x8, [x19, #1264]
	ldr	x9, [x9, #8]
.LBB15_256:
	ldr	x11, [x9], #8
	subs	w10, w10, #1
	and	x11, x11, #0xf8f8f8f8f8f8f8f8
	str	x11, [x8], #8
	b.ne	.LBB15_256
	b	.LBB15_290
.LBB15_257:
	cbz	w9, .LBB15_260
	ldr	x8, [x19, #1760]
	ldr	x1, [x19, #1264]
	ldrsw	x2, [x19, #504]
	ldr	x0, [x8, #8]
	bl	memcpy
	ldr	w8, [x19, #1872]
	tbnz	w8, #1, .LBB15_293
	tst	w8, #0x4
	adrp	x8, .L.str.182
	adrp	x10, .L.str.183
	ldr	w9, [x20]
	add	x8, x8, :lo12:.L.str.182
	add	x10, x10, :lo12:.L.str.183
	csel	x1, x10, x8, eq
	cmp	w9, #2
	b.lt	.LBB15_294
	b	.LBB15_433
.LBB15_260:
	tbz	w22, #3, .LBB15_263
	mov	w9, #9
	and	w9, w8, w9
	cbz	w9, .LBB15_263
.LBB15_262:
	ldr	x0, [sp, #128]
	bl	fast_update_to_auto_image
	b	.LBB15_294
.LBB15_263:
	adrp	x7, .LJTI15_1
	mov	w30, #65535
	add	x7, x7, :lo12:.LJTI15_1
	tbz	w22, #0, .LBB15_295
	tbz	w8, #0, .LBB15_295
	ldr	w8, [x19, #516]
	ldr	w9, [x19, #512]
	add	w10, w8, #7
	cmp	w8, #0
	csel	w12, w10, w8, lt
	cmp	w9, #1
	b.lt	.LBB15_307
	ldr	x13, [x19, #1768]
	asr	w12, w12, #3
	ldr	x15, [x19, #1776]
	sub	w17, w12, #1
	mov	w21, wzr
	mov	w10, wzr
	ldr	x11, [x19, #1480]
	ubfx	w14, w22, #2, #1
	ldr	x13, [x13, #8]
	add	x17, x17, #1
	ldr	x15, [x15, #8]
	ldr	x16, [x19, #1336]
	ldr	x0, [x19, #1264]
	b	.LBB15_269
.LBB15_267:
	add	x15, x15, x17, lsl #3
.LBB15_268:
	add	w10, w10, #1
	cmp	w10, w9
	b.eq	.LBB15_308
.LBB15_269:
	cmp	w8, #8
	b.lt	.LBB15_268
	mov	w1, wzr
	mov	x2, x15
	b	.LBB15_272
.LBB15_271:
	add	x0, x0, #8
	add	x16, x16, #8
	add	x2, x2, #8
	add	x13, x13, #8
	add	x11, x11, #8
	add	w1, w1, #1
	cmp	w1, w12
	b.eq	.LBB15_267
.LBB15_272:
	ldr	x5, [x0]
	ldr	x4, [x13]
	cmp	x5, x4
	b.ne	.LBB15_275
	tbz	w22, #2, .LBB15_271
	ldr	x3, [x16]
	orr	x3, x3, #0x404040404040404
	str	x3, [x16]
	b	.LBB15_271
.LBB15_275:
	mov	x3, xzr
	and	w4, w4, #0xff
	and	w5, w5, #0xff
	cmp	w5, w4
	b.eq	.LBB15_283
.LBB15_276:
	ldrb	w6, [x2, x3]
	cmp	w6, #255
	b.ne	.LBB15_284
	ldrb	w6, [x11, x3]
	cbz	w6, .LBB15_279
	ldrb	w6, [x16, x3]
	cmp	w5, w6
	b.ne	.LBB15_282
.LBB15_279:
	and	w5, w4, #0x4
	strb	w4, [x0, x3]
	orr	w5, w14, w5, lsr #2
	cmp	w5, #1
	b.ne	.LBB15_281
	and	w4, w4, #0xfffffffb
	strb	w4, [x0, x3]
	ldrb	w4, [x16, x3]
	orr	w4, w4, #0x4
	strb	w4, [x16, x3]
.LBB15_281:
	strb	wzr, [x11, x3]
	b	.LBB15_284
.LBB15_282:
	mov	w21, #1
	cmp	x3, #7
	b.ne	.LBB15_285
	b	.LBB15_271
.LBB15_283:
	tbnz	w22, #2, .LBB15_286
.LBB15_284:
	cmp	x3, #7
	b.eq	.LBB15_271
.LBB15_285:
	add	x4, x0, x3
	add	x6, x13, x3
	add	x3, x3, #1
	ldrb	w5, [x4, #1]
	ldrb	w4, [x6, #1]
	cmp	w5, w4
	b.ne	.LBB15_276
	b	.LBB15_283
.LBB15_286:
	ldrb	w4, [x16, x3]
	orr	w4, w4, #0x4
	strb	w4, [x16, x3]
	cmp	x3, #7
	b.ne	.LBB15_285
	b	.LBB15_271
.LBB15_287:
	ldr	w8, [x19, #504]
	cmp	w8, #1
	b.lt	.LBB15_290
	ldr	x10, [x19, #1760]
	mov	x8, xzr
	ldr	x9, [x19, #1264]
	ldr	x10, [x10, #8]
.LBB15_289:
	ldrb	w11, [x10, x8]
	and	w12, w11, #0xf0
	tst	w11, #0x8
	csel	w11, w12, w24, eq
	strb	w11, [x9, x8]
	add	x8, x8, #1
	ldr	w11, [x19, #504]
	cmp	w8, w11
	b.lt	.LBB15_289
.LBB15_290:
	ldr	x0, [x19, #1552]
	mov	w1, wzr
	ldrsw	x2, [x19, #504]
	bl	memset
	ldr	x0, [x19, #1480]
	mov	w1, wzr
	ldrsw	x2, [x19, #504]
	bl	memset
	tbnz	w22, #2, .LBB15_297
	ldr	w8, [x20]
	cmp	w8, #2
	b.ge	.LBB15_431
	tbnz	w22, #3, .LBB15_262
	b	.LBB15_294
.LBB15_293:
	ldr	w8, [x20]
	cmp	w8, #1
	b.gt	.LBB15_432
.LBB15_294:
	adrp	x7, .LJTI15_1
	mov	w30, #65535
	add	x7, x7, :lo12:.LJTI15_1
.LBB15_295:
	str	w22, [x19, #1872]
	tbnz	w22, #3, .LBB15_310
.LBB15_296:
	tbz	w22, #3, .LBB15_311
	b	.LBB15_313
.LBB15_297:
	adrp	x7, .LJTI15_1
	mov	w30, #65535
	add	x7, x7, :lo12:.LJTI15_1
	cmp	w26, #8
	b.lt	.LBB15_305
	mov	w8, wzr
	ldr	x9, [x19, #1336]
	subs	w10, w21, #1
	b.eq	.LBB15_303
	add	x11, x9, w10, uxtw #3
	cmp	x11, x9
	b.lo	.LBB15_303
	add	x10, x10, #1
	and	x8, x10, #0x1fffffffe
	mov	x12, x8
	add	x11, x9, x8, lsl #3
	add	x9, x9, #8
.LBB15_301:
	ldp	x13, x14, [x9, #-8]
	subs	x12, x12, #2
	orr	x13, x13, #0x404040404040404
	orr	x14, x14, #0x404040404040404
	stp	x13, x14, [x9, #-8]
	add	x9, x9, #16
	b.ne	.LBB15_301
	mov	x9, x11
	cmp	x10, x8
	b.eq	.LBB15_305
.LBB15_303:
	sub	w8, w21, w8
.LBB15_304:
	ldr	x10, [x9]
	subs	w8, w8, #1
	orr	x10, x10, #0x404040404040404
	str	x10, [x9], #8
	b.ne	.LBB15_304
.LBB15_305:
	ldr	w8, [x20]
	cmp	w8, #2
	b.ge	.LBB15_434
.LBB15_306:
	mov	w8, #3
	str	w8, [x19, #1872]
	b	.LBB15_311
.LBB15_307:
	mov	w21, wzr
.LBB15_308:
	and	w8, w22, #0xfffffff9
	ldr	w9, [x20]
	orr	w8, w8, #0x2
	tst	w22, #0x4
	csel	w20, w22, w8, eq
	cmp	w9, #1
	b.gt	.LBB15_430
.LBB15_309:
	and	w8, w21, #0x1
	mov	w22, w20
	ldr	x19, [sp, #120]
	ldr	x20, [sp, #88]
	strb	w8, [x19, #2078]
	str	w22, [x19, #1872]
	tbz	w22, #3, .LBB15_296
.LBB15_310:
	str	w27, [x23, #76]
	tbnz	w22, #3, .LBB15_313
.LBB15_311:
	ldr	w8, [x20]
	cmp	w8, #1
	b.lt	.LBB15_314
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.125
	adrp	x2, .L.str.124
	ldr	w3, [x25]
	ldr	w4, [x23, #12]
	add	x1, x1, :lo12:.L.str.125
	ldr	x0, [x8]
	add	x2, x2, :lo12:.L.str.124
	bl	_dev_info
	b	.LBB15_345
.LBB15_313:
	ldr	w8, [x20]
	cmp	w8, #1
	b.ge	.LBB15_344
.LBB15_314:
	ldrb	w8, [x19, #2108]
	ldrb	w9, [x23, #101]
	cmp	w8, #0
	csel	w8, wzr, w9, eq
	tst	w8, #0xff
	strb	w8, [x23, #89]
	b.eq	.LBB15_341
	ldp	w25, w22, [x23, #108]
	ldr	x21, [x19, #1192]
	str	wzr, [x23, #104]
	strh	wzr, [x23, #116]
	strb	wzr, [x23, #118]
	stp	w25, w22, [x23, #92]
	cbz	x21, .LBB15_348
	ldr	w28, [x19, #516]
	cmp	w28, #1
	b.lt	.LBB15_348
	ldr	w26, [x19, #512]
	cmp	w26, #1
	b.lt	.LBB15_348
	cmp	w25, #1
	b.lt	.LBB15_348
	ldr	w8, [x20]
	cmp	w8, #1
	b.ge	.LBB15_347
	cmp	w22, #10
	b.eq	.LBB15_348
.LBB15_321:
	and	x8, x26, #0xffff
	cbz	w8, .LBB15_348
	mul	w10, w25, w25
	mov	x9, xzr
	ubfx	w11, w28, #1, #16
	ubfx	x13, x26, #1, #16
	lsl	w12, w10, #2
	b	.LBB15_324
.LBB15_323:
	add	x9, x9, #1
	cmp	x9, x8
	b.eq	.LBB15_348
.LBB15_324:
	sub	x17, x9, x13
	cmp	x17, #0
	cinc	w14, w27, lt
	cmp	w17, #0
	cneg	w15, w17, mi
	cbz	w11, .LBB15_323
	asr	x1, x17, #63
	mul	x17, x17, x17
	mov	w16, wzr
	sub	w0, w26, w9
	and	w1, w1, #0x3
	b	.LBB15_329
.LBB15_326:
	sdiv	w2, w0, w25
.LBB15_327:
	cmp	w2, w30
	csel	w2, w2, w30, lt
.LBB15_328:
	add	w16, w16, #1
	cmp	w11, w16
	strh	w2, [x21], #2
	b.eq	.LBB15_323
.LBB15_329:
	lsl	w2, w16, #1
	sub	w3, w22, #1
	cmp	w3, #8
	b.hi	.LBB15_338
.Ltmp18:
	adr	x4, .Ltmp18
	ldrsw	x5, [x7, x3, lsl #2]
	add	x4, x4, x5
	br	x4
.LBB15_331:
	and	w2, w2, #0xffff
	sub	w2, w2, w11
	smaddl	x2, w2, w2, x17
	udiv	x2, x2, x10
	cmp	x2, x30
	csel	w2, w2, w30, lo
	b	.LBB15_328
.LBB15_332:
	and	w2, w2, #0xffff
	subs	w2, w2, w11
	cneg	w2, w2, mi
	add	w2, w2, w15
	b	.LBB15_335
.LBB15_333:
	and	w2, w2, #0xffff
	subs	w2, w2, w11
	cneg	w2, w2, mi
	cmp	w2, w15
	csel	w2, w2, w15, hi
	b	.LBB15_335
.LBB15_334:
	and	w2, w2, #0xffff
	subs	w2, w2, w11
	cneg	w2, w2, mi
	cmp	w2, w15
	csel	w2, w2, w15, lo
.LBB15_335:
	udiv	w2, w2, w25
	b	.LBB15_337
.LBB15_336:
	and	w2, w2, #0xffff
	sub	w2, w2, w11
	cmp	w2, #0
	smaddl	x3, w2, w2, x17
	csel	w2, w1, w14, ge
	orr	w2, w2, #0x4
	udiv	x3, x3, x12
	mul	w2, w2, w3
.LBB15_337:
	cmp	w2, w30
	csel	w2, w2, w30, lo
	b	.LBB15_328
.LBB15_338:
	and	w2, w2, #0xffff
	sdiv	w2, w2, w25
	b	.LBB15_328
.LBB15_339:
	sub	w2, w28, w2, uxth
	sdiv	w2, w2, w25
	b	.LBB15_327
.LBB15_340:
	sdiv	w2, w9, w25
	b	.LBB15_328
.LBB15_341:
	ldr	w8, [x23, #12]
	mov	w9, #257
	str	wzr, [sp, #72]
	strb	w27, [x23, #118]
	strh	w9, [x23, #116]
	str	w8, [x23, #24]
	b	.LBB15_349
.LBB15_342:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.133
	adrp	x2, .L.str.134
	add	x1, x1, :lo12:.L.str.133
	add	x2, x2, :lo12:.L.str.134
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_16
.LBB15_343:
	adrp	x1, .L.str.157
	adrp	x2, .L.str.134
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.157
	add	x2, x2, :lo12:.L.str.134
	mov	w3, w21
	bl	_dev_info
	ldr	w8, [x19, #184]
	b	.LBB15_26
.LBB15_344:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.123
	ldp	w4, w5, [x23, #12]
	adrp	x2, .L.str.124
	ldr	w3, [x25]
	ldr	x0, [x8]
	add	x1, x1, :lo12:.L.str.123
	add	x2, x2, :lo12:.L.str.124
	bl	_dev_info
.LBB15_345:
	adrp	x7, .LJTI15_1
	mov	w30, #65535
	add	x7, x7, :lo12:.LJTI15_1
	b	.LBB15_314
.LBB15_346:
	ldrb	w8, [x19, #1872]
	tbnz	w8, #2, .LBB15_179
	b	.LBB15_180
.LBB15_347:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.186
	adrp	x2, .L.str.187
	add	x1, x1, :lo12:.L.str.186
	add	x2, x2, :lo12:.L.str.187
	mov	w3, w22
	ldr	x0, [x8]
	mov	w4, w25
	bl	_dev_info
	adrp	x7, .LJTI15_1
	mov	w30, #65535
	add	x7, x7, :lo12:.LJTI15_1
	cmp	w22, #10
	b.ne	.LBB15_321
.LBB15_348:
	str	wzr, [sp, #72]
	mov	w28, #2
	str	wzr, [x23, #24]
.LBB15_349:
	ldr	w22, [sp, #80]
.LBB15_350:
	ldrb	w9, [x19, #1872]
	mov	w8, wzr
	mov	w10, #9
	tst	w9, w10
	b.ne	.LBB15_360
	ldr	w9, [sp, #84]
	tst	w9, #0xff
	b.ne	.LBB15_360
	ldr	w8, [x19, #264]
	cmp	w8, #230
	b.eq	.LBB15_359
	ldrb	w8, [x23, #121]
	ldr	w9, [sp, #136]
	cmp	w8, #0
	cset	w8, ne
	eor	w9, w9, #0x1
	orr	w8, w9, w8
	tbnz	w8, #0, .LBB15_359
	ldr	w8, [x23, #4]
	cmp	w8, #1
	b.ne	.LBB15_359
	ldrb	w8, [x23]
	cbz	w8, .LBB15_411
	mov	w25, w22
	ldr	w22, [x19, #1800]
	lsl	w4, w22, #8
	cmp	w4, #4, lsl #12
	b.le	.LBB15_412
	ldr	w8, [x20]
	cmp	w8, #1
	b.ge	.LBB15_435
	mov	w8, wzr
	b	.LBB15_421
.LBB15_359:
	mov	w8, wzr
.LBB15_360:
	ldrb	w9, [x19, #1872]
	str	w8, [x23, #8]
	tbz	w9, #3, .LBB15_363
	ldrb	w8, [x23, #122]
	ldrb	w9, [x23, #123]
	orr	w8, w9, w8
	tst	w8, #0xff
	strb	w8, [x23, #124]
	b.ne	.LBB15_363
	ldrb	w8, [x19, #2078]
	cbz	w8, .LBB15_396
.LBB15_363:
	ldr	w8, [x23, #76]
.LBB15_364:
	cmp	w8, #2
	b.ne	.LBB15_383
	bl	ebc_power_on
	mov	x0, x19
	mov	w1, #14
	mov	w2, #1
	bl	ebc_lut_update
	adrp	x8, global_ebc
	ldr	x10, [x8, :lo12:global_ebc]
	ldr	w8, [x10, #192]
	cmp	w8, #1
	b.lt	.LBB15_378
	ldr	w10, [x10, #188]
	mov	w12, wzr
	mov	w9, wzr
	ldr	x11, [x19, #1552]
	ldr	x13, [x19, #1480]
	sub	w16, w10, #1
	ldr	x14, [x19, #1408]
	ldr	x15, [x19, #1336]
	add	x16, x16, #1
	ldr	x17, [x19, #1264]
	b	.LBB15_369
.LBB15_367:
	add	x17, x17, x16
.LBB15_368:
	add	w9, w9, #1
	cmp	w9, w8
	b.eq	.LBB15_379
.LBB15_369:
	cmp	w10, #1
	b.lt	.LBB15_368
	mov	w0, w10
	mov	x1, x17
	b	.LBB15_374
.LBB15_371:
	mov	w2, #248
.LBB15_372:
	mov	w12, #4
	strb	wzr, [x14]
	strb	wzr, [x13]
	strb	w2, [x15]
	strb	w28, [x11]
.LBB15_373:
	add	x1, x1, #1
	add	x15, x15, #1
	add	x14, x14, #1
	add	x13, x13, #1
	add	x11, x11, #1
	subs	w0, w0, #1
	b.eq	.LBB15_367
.LBB15_374:
	ldrb	w2, [x1]
	ldrb	w3, [x15]
	cmp	w2, w3
	b.ne	.LBB15_373
	ldrb	w2, [x14]
	tbnz	w2, #2, .LBB15_371
	tbz	w2, #3, .LBB15_373
	mov	w2, #232
	b	.LBB15_372
.LBB15_378:
	mov	w12, wzr
.LBB15_379:
	ldrb	w8, [x23, #123]
	str	wzr, [x23, #76]
	ldrb	w9, [x23, #122]
	orr	w10, w8, w12
	orr	w9, w9, w12
	strb	w10, [x23, #123]
	strb	w9, [x23, #122]
	cbz	w12, .LBB15_382
	ldr	w8, [x20]
	cmp	w8, #0
	b.le	.LBB15_383
	adrp	x1, .L.str.158
	add	x1, x1, :lo12:.L.str.158
	b	.LBB15_405
.LBB15_382:
	orr	w8, w9, w8
	adrp	x10, .L.str.161
	cmp	w8, #0
	adrp	x8, .L.str.160
	ldr	w9, [x20]
	add	x8, x8, :lo12:.L.str.160
	add	x10, x10, :lo12:.L.str.161
	csel	x1, x10, x8, eq
	cmp	w9, #1
	b.ge	.LBB15_405
.LBB15_383:
	ldr	x0, [sp, #128]
	mov	w1, #-129
	bl	ebc_dump_debug_buffers
	adrp	x8, ebc_assist_task
	ldr	x0, [x8, :lo12:ebc_assist_task]
	bl	wake_up_process
	ldrb	w8, [x23, #122]
	ldrb	w9, [x23, #123]
	orr	w8, w9, w8
	tst	w8, #0xff
	strb	w8, [x23, #124]
	b.ne	.LBB15_385
	ldrb	w8, [x19, #2078]
	cbz	w8, .LBB15_393
.LBB15_385:
	ldr	w8, [x23, #8]
	cbz	w8, .LBB15_389
	cmp	w8, #1
	b.ne	.LBB15_428
	ldr	w8, [x20]
	cmp	w8, #2
	b.ge	.LBB15_422
.LBB15_388:
	ldr	x8, [sp, #96]
	str	wzr, [x8, #48]
	//APP
	dmb	ish
	//NO_APP
	b	.LBB15_3
.LBB15_389:
	ldr	w8, [x20]
	cmp	w8, #2
	b.ge	.LBB15_423
.LBB15_390:
	ldr	w8, [x19, #1872]
	cmp	w8, #9
	b.hi	.LBB15_1
	lsl	w8, w27, w8
	mov	w9, #552
	tst	w8, w9
	b.eq	.LBB15_1
	ldrsw	x8, [x19, #184]
	mov	w2, #2
	ldr	x1, [sp, #128]
	add	x8, x19, x8, lsl #3
	ldr	x0, [x8, #1840]
	bl	get_auto_data
	b	.LBB15_2
.LBB15_393:
	ldrb	w8, [x23, #89]
	cbz	w8, .LBB15_399
	ldrb	w8, [x23, #116]
	cbz	w8, .LBB15_385
	ldrb	w8, [x23, #117]
	cbnz	w8, .LBB15_400
	b	.LBB15_385
.LBB15_396:
	ldrb	w8, [x23, #89]
	cbz	w8, .LBB15_406
	ldrb	w8, [x23, #116]
	cbz	w8, .LBB15_363
	ldrb	w8, [x23, #117]
	cbnz	w8, .LBB15_407
	b	.LBB15_363
.LBB15_399:
	ldr	w8, [x23, #24]
	cmp	w8, #0
	b.gt	.LBB15_385
.LBB15_400:
	ldrb	w8, [x19, #2076]
	mov	w9, #257
	str	wzr, [x23, #24]
	strb	w27, [x23, #118]
	strh	w9, [x23, #116]
	cbnz	w8, .LBB15_385
	ldrb	w8, [x19, #2077]
	cbnz	w8, .LBB15_385
	ldr	w8, [x20]
	cmp	w8, #1
	b.ge	.LBB15_437
.LBB15_403:
	ldrb	w8, [x23, #120]
	cmp	w8, #1
	b.ne	.LBB15_427
	str	wzr, [sp, #108]
	strb	wzr, [x23, #120]
	b	.LBB15_428
.LBB15_405:
	ldr	x8, [sp, #128]
	adrp	x2, .L.str.159
	add	x2, x2, :lo12:.L.str.159
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_383
.LBB15_406:
	ldr	w8, [x23, #24]
	cmp	w8, #0
	b.gt	.LBB15_363
.LBB15_407:
	ldrb	w8, [x19, #2076]
	mov	w9, #257
	str	wzr, [x23, #24]
	strb	w27, [x23, #118]
	strh	w9, [x23, #116]
	cbnz	w8, .LBB15_363
	ldrb	w8, [x19, #2077]
	cbnz	w8, .LBB15_363
	ldr	w8, [x23, #76]
	cmp	w8, #1
	b.ne	.LBB15_364
	ldr	x1, [x19, #408]
	mov	w0, #8
	ldr	x2, [sp, #16]
	mov	w3, #3
	bl	queue_delayed_work_on
	b	.LBB15_363
.LBB15_411:
	mov	w8, #1
	b	.LBB15_360
.LBB15_412:
	sxtw	x2, w4
	ldr	x0, [sp, #64]
	mov	w1, wzr
	ldr	x21, [x19, #1824]
	bl	memset
	mov	x8, xzr
	lsl	x9, x22, #10
	b	.LBB15_414
.LBB15_413:
	add	x8, x8, #1
	cmp	x8, #32
	b.eq	.LBB15_419
.LBB15_414:
	mov	x10, xzr
	lsl	x11, x8, #1
	ldr	x12, [sp, #64]
	b	.LBB15_416
.LBB15_415:
	add	x10, x10, #1
	add	x12, x12, #8
	cmp	x10, #32
	b.eq	.LBB15_413
.LBB15_416:
	cmp	w22, #1
	b.lt	.LBB15_415
	add	x14, x8, x10, lsl #5
	mov	x13, xzr
	add	x14, x21, x14
	mov	x15, x12
.LBB15_418:
	ldrb	w16, [x14, w13, sxtw]
	add	x13, x13, #1024
	ldr	x17, [x15]
	cmp	x9, x13
	lsl	x16, x16, x11
	orr	x16, x16, x17
	str	x16, [x15]
	add	x15, x15, #256
	b.ne	.LBB15_418
	b	.LBB15_415
.LBB15_419:
	ldr	w8, [x20]
	cmp	w8, #2
	mov	w8, #256
	strh	w8, [x23]
	b.ge	.LBB15_436
.LBB15_420:
	mov	w8, #1
.LBB15_421:
	mov	w22, w25
	b	.LBB15_360
.LBB15_422:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.127
	adrp	x2, .L.str.118
	add	x1, x1, :lo12:.L.str.127
	add	x2, x2, :lo12:.L.str.118
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_388
.LBB15_423:
	adrp	x1, .L.str.128
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.128
	ldr	w3, [x19, #184]
	add	x2, x2, :lo12:.L.str.118
	ldr	w4, [x19, #520]
	ldr	w5, [x19, #1872]
	bl	_dev_info
	b	.LBB15_390
.LBB15_424:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.173
	adrp	x2, .L.str.174
	add	x1, x1, :lo12:.L.str.173
	add	x2, x2, :lo12:.L.str.174
	mov	w28, w12
	ldr	x0, [x8]
	bl	_dev_info
	mov	w12, w28
	b	.LBB15_127
.LBB15_425:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.137
	adrp	x2, .L.str.134
	add	x1, x1, :lo12:.L.str.137
	add	x2, x2, :lo12:.L.str.134
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_23
.LBB15_426:
	ldr	x8, [sp, #128]
	adrp	x2, .L.str.159
	add	x2, x2, :lo12:.L.str.159
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_55
.LBB15_427:
	str	wzr, [sp, #108]
.LBB15_428:
	bl	schedule
	ldr	w8, [x20]
	cmp	w8, #2
	b.lt	.LBB15_4
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.129
	adrp	x2, .L.str.118
	add	x1, x1, :lo12:.L.str.129
	add	x2, x2, :lo12:.L.str.118
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_4
.LBB15_430:
	adrp	x8, .L.str.185
	adrp	x9, .L.str.177
	tst	w22, #0x4
	add	x8, x8, :lo12:.L.str.185
	add	x9, x9, :lo12:.L.str.177
	adrp	x1, .L.str.184
	csel	x3, x9, x8, eq
	ldr	x8, [sp, #128]
	adrp	x9, .L.str.112
	tst	w21, #0x1
	add	x9, x9, :lo12:.L.str.112
	adrp	x2, .L.str.159
	ldr	x0, [x8]
	adrp	x8, .L.str.113
	add	x8, x8, :lo12:.L.str.113
	add	x1, x1, :lo12:.L.str.184
	csel	x4, x8, x9, ne
	add	x2, x2, :lo12:.L.str.159
	bl	_dev_info
	adrp	x7, .LJTI15_1
	mov	w30, #65535
	add	x7, x7, :lo12:.LJTI15_1
	b	.LBB15_309
.LBB15_431:
	ldr	x8, [sp, #128]
	adrp	x9, .L.str.178
	tst	w22, #0x2
	add	x9, x9, :lo12:.L.str.178
	adrp	x1, .L.str.176
	adrp	x2, .L.str.174
	ldr	x0, [x8]
	adrp	x8, .L.str.177
	add	x8, x8, :lo12:.L.str.177
	add	x1, x1, :lo12:.L.str.176
	csel	x3, x9, x8, eq
	add	x2, x2, :lo12:.L.str.174
	bl	_dev_info
	tbnz	w22, #3, .LBB15_262
	b	.LBB15_294
.LBB15_432:
	adrp	x1, .L.str.181
	add	x1, x1, :lo12:.L.str.181
.LBB15_433:
	ldr	x8, [sp, #128]
	adrp	x2, .L.str.174
	add	x2, x2, :lo12:.L.str.174
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_294
.LBB15_434:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.175
	adrp	x2, .L.str.174
	add	x1, x1, :lo12:.L.str.175
	add	x2, x2, :lo12:.L.str.174
	ldr	x0, [x8]
	bl	_dev_info
	adrp	x7, .LJTI15_1
	mov	w30, #65535
	add	x7, x7, :lo12:.LJTI15_1
	b	.LBB15_306
.LBB15_435:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.143
	adrp	x2, .L.str.144
	add	x1, x1, :lo12:.L.str.143
	add	x2, x2, :lo12:.L.str.144
	mov	w3, w22
	ldr	x0, [x8]
	bl	_dev_info
	mov	w8, wzr
	b	.LBB15_421
.LBB15_436:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.188
	adrp	x2, .L.str.144
	add	x1, x1, :lo12:.L.str.188
	add	x2, x2, :lo12:.L.str.144
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_420
.LBB15_437:
	ldr	x8, [sp, #128]
	adrp	x1, .L.str.126
	adrp	x2, .L.str.118
	add	x1, x1, :lo12:.L.str.126
	add	x2, x2, :lo12:.L.str.118
	ldr	x0, [x8]
	bl	_dev_info
	b	.LBB15_403
.Lfunc_end15:
	.size	ebc_thread, .Lfunc_end15-ebc_thread
	.section	.rodata,"a",@progbits
	.p2align	2
.LJTI15_0:
	.word	.LBB15_240-.Ltmp17
	.word	.LBB15_237-.Ltmp17
	.word	.LBB15_241-.Ltmp17
	.word	.LBB15_232-.Ltmp17
	.word	.LBB15_233-.Ltmp17
	.word	.LBB15_234-.Ltmp17
	.word	.LBB15_242-.Ltmp17
	.word	.LBB15_243-.Ltmp17
	.word	.LBB15_232-.Ltmp17
	.word	.LBB15_233-.Ltmp17
	.word	.LBB15_234-.Ltmp17
	.word	.LBB15_235-.Ltmp17
	.word	.LBB15_235-.Ltmp17
	.word	.LBB15_236-.Ltmp17
	.word	.LBB15_244-.Ltmp17
	.word	.LBB15_236-.Ltmp17
	.word	.LBB15_246-.Ltmp17
	.word	.LBB15_237-.Ltmp17
	.word	.LBB15_237-.Ltmp17
	.word	.LBB15_237-.Ltmp17
	.word	.LBB15_245-.Ltmp17
	.p2align	2
.LJTI15_1:
	.word	.LBB15_331-.Ltmp18
	.word	.LBB15_332-.Ltmp18
	.word	.LBB15_333-.Ltmp18
	.word	.LBB15_334-.Ltmp18
	.word	.LBB15_336-.Ltmp18
	.word	.LBB15_338-.Ltmp18
	.word	.LBB15_326-.Ltmp18
	.word	.LBB15_339-.Ltmp18
	.word	.LBB15_340-.Ltmp18

	.text
	.p2align	2
	.type	ebc_delay_power_off,@function
ebc_delay_power_off:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	adrp	x8, global_ebc
	stp	x20, x19, [sp, #16]
	mov	x29, sp
	ldr	x20, [x8, :lo12:global_ebc]
	ldr	w8, [x20, #1868]
	cbz	w8, .LBB16_9
	ldr	w8, [x20, #2084]
	cbz	w8, .LBB16_3
	mov	x0, xzr
	bl	ebc_notify
.LBB16_3:
	ldr	x0, [x20, #8]
	str	wzr, [x20, #1868]
	ldr	x8, [x0, #176]
	blr	x8
	ldrb	w8, [x20, #296]
	cbz	w8, .LBB16_5
	mov	w0, #10
	bl	msleep
.LBB16_5:
	ldr	x0, [x20, #16]
	cbz	x0, .LBB16_10
	ldr	x8, [x0, #32]
	mov	w1, wzr
	blr	x8
	mov	w19, wzr
	ldr	w8, [x20, #2072]
	cbz	w8, .LBB16_8
.LBB16_7:
	add	x0, x20, #1880
	str	wzr, [x20, #2072]
	bl	__pm_relax
.LBB16_8:
	ldr	w8, [x20, #2088]
	cmp	w8, #1
	b.ge	.LBB16_11
.LBB16_9:
	ldp	x20, x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.LBB16_10:
	ldr	x0, [x20, #24]
	bl	regulator_disable
	mov	w19, w0
	ldr	w8, [x20, #2072]
	cbnz	w8, .LBB16_7
	b	.LBB16_8
.LBB16_11:
	adrp	x1, .L.str.132
	adrp	x2, .L.str.131
	ldr	x0, [x20, #304]
	add	x1, x1, :lo12:.L.str.132
	add	x2, x2, :lo12:.L.str.131
	mov	w3, w19
	bl	_dev_info
	b	.LBB16_9
.Lfunc_end16:
	.size	ebc_delay_power_off, .Lfunc_end16-ebc_delay_power_off

	.p2align	2
	.type	ebc_wake_up_for_ghost_rm_last,@function
ebc_wake_up_for_ghost_rm_last:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	adrp	x8, global_ebc
	mov	w9, #34952
	mov	x29, sp
	ldr	x8, [x8, :lo12:global_ebc]
	add	x8, x8, x9
	ldrb	w9, [x8]
	tbz	w9, #1, .LBB17_3
	ldr	w9, [x8, #12]
	cbz	w9, .LBB17_3
	mov	w9, #2
	adrp	x10, ebc_task
	str	w9, [x8, #12]
	ldr	x0, [x10, :lo12:ebc_task]
	bl	wake_up_process
.LBB17_3:
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end17:
	.size	ebc_wake_up_for_ghost_rm_last, .Lfunc_end17-ebc_wake_up_for_ghost_rm_last

	.p2align	2
	.type	get_auto_data,@function
get_auto_data:
	sub	sp, sp, #240
	str	x30, [x18], #8
	stp	x29, x30, [sp, #144]
	add	x29, sp, #144
	stp	x28, x27, [sp, #160]
	adrp	x9, global_ebc
	stp	x26, x25, [sp, #176]
	stp	x24, x23, [sp, #192]
	stp	x22, x21, [sp, #208]
	stp	x20, x19, [sp, #224]
	str	x0, [sp, #24]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	stur	x8, [x29, #-8]
	mov	w8, #34596
	ldr	x21, [x9, :lo12:global_ebc]
	add	x3, x1, x8
	str	w2, [sp, #8]
	ldr	w9, [x21, #272]
	stp	x3, x1, [sp, #48]
	cbz	w9, .LBB18_5
	ldp	w8, w10, [x3]
	ldr	w9, [x3, #8]
	ldr	x11, [x1, #1520]
	ldr	x24, [x1, #960]
	stp	w8, w9, [x29, #-20]
	ldr	x8, [x1, #1528]
	stur	w10, [x29, #-12]
	mov	x9, #1024
	mov	x10, #1538
	movk	x9, #3080, lsl #16
	stp	x11, x8, [x29, #-48]
	ldr	x8, [x21, #120]
	movk	x10, #3594, lsl #16
	movk	x9, #5136, lsl #32
	movk	x10, #5650, lsl #32
	ldr	x19, [x1, #1032]
	ldr	x25, [x1, #1176]
	movk	x9, #7192, lsl #48
	ldr	x26, [x1, #1248]
	movk	x10, #7706, lsl #48
	ldrb	w12, [x3, #77]
	stur	x11, [x29, #-32]
	ldr	w8, [x8, #120]
	stp	x10, x9, [x29, #-64]
	str	w8, [sp, #44]
	cbz	w12, .LBB18_11
	ldrb	w8, [x3, #104]
	cbz	w8, .LBB18_10
	ldrb	w8, [x3, #105]
	mov	w9, #1
	cbz	w8, .LBB18_10
	mov	w8, #257
	strb	w9, [x3, #106]
	str	wzr, [sp, #68]
	str	wzr, [x3, #12]
	strh	w8, [x3, #104]
	b	.LBB18_12
.LBB18_5:
	ldr	x13, [x21, #120]
	ldr	w8, [x13, #116]
	cbz	w8, .LBB18_50
	ldp	w16, w14, [x3, #4]
	ldr	w15, [x3]
	ldr	x9, [x1, #960]
	ldr	x10, [x1, #1032]
	stp	w15, w14, [x29, #-20]
	ldr	w14, [x21, #260]
	ldr	x11, [x1, #1176]
	stur	w16, [x29, #-12]
	ldr	x12, [x1, #1248]
	ldr	x17, [x1, #1520]
	str	w14, [sp, #44]
	ldr	x0, [x1, #1528]
	ldrb	w14, [x3, #77]
	ldr	w13, [x13, #120]
	stur	x17, [x29, #-32]
	stp	x17, x0, [x29, #-48]
	str	w13, [sp, #12]
	cbz	w14, .LBB18_54
	ldrb	w13, [x3, #104]
	cbz	w13, .LBB18_55
	ldrb	w13, [x3, #105]
	mov	w17, #1
	cbz	w13, .LBB18_56
	mov	w13, #257
	strb	w17, [x3, #106]
	mov	w17, wzr
	str	wzr, [x3, #12]
	strh	w13, [x3, #104]
	b	.LBB18_56
.LBB18_10:
	mov	w8, #1
	str	w8, [sp, #68]
	b	.LBB18_12
.LBB18_11:
	str	wzr, [sp, #68]
.LBB18_12:
	ldp	w10, w8, [x21, #188]
	cmp	w8, #0
	str	w10, [sp, #32]
	cinc	w9, w8, lt
	lsr	w20, w10, #3
	asr	w10, w9, #1
	cmp	w2, #2
	b.ne	.LBB18_14
	mov	w21, wzr
	b	.LBB18_15
.LBB18_14:
	mul	w9, w10, w20
	mov	w21, w10
	mov	w10, w8
	sbfiz	x9, x9, #3, #32
	add	x24, x24, x9
	add	x19, x19, x9
	add	x25, x25, x9
	add	x26, x26, x9
.LBB18_15:
	str	w10, [sp, #40]
	subs	w8, w10, w21
	ldr	w10, [sp, #44]
	mov	w1, wzr
	mul	w2, w8, w10
	ldr	x8, [sp, #24]
	mul	w9, w21, w10
	add	x0, x8, x9
	bl	memset
	ldr	w8, [sp, #40]
	mov	w9, #1
	cmp	w8, w21
	b.le	.LBB18_44
	cmp	w20, #1
	adrp	x1, _8_8bit_mask
	adrp	x2, .L__const.get_normal_panel_auto_data.offset
	mov	w8, wzr
	mov	x10, xzr
	csinc	w12, w20, wzr, gt
	add	x16, sp, #72
	sub	x17, x29, #48
	sub	x0, x29, #20
	mov	w11, #1
	add	x1, x1, :lo12:_8_8bit_mask
	add	x2, x2, :lo12:.L__const.get_normal_panel_auto_data.offset
	b	.LBB18_18
.LBB18_17:
	ldr	w13, [sp, #40]
	add	w21, w21, #1
	cmp	w21, w13
	b.eq	.LBB18_45
.LBB18_18:
	ldr	w13, [sp, #44]
	tst	w21, #0x1
	ldr	x14, [sp, #24]
	sub	x15, x29, #56
	mul	w13, w21, w13
	add	x13, x14, x13
	sub	x14, x29, #64
	csel	x10, x13, x10, eq
	ldr	w13, [sp, #32]
	csel	x3, x15, x14, eq
	cmp	w13, #8
	b.lo	.LBB18_17
	mov	x4, xzr
	b	.LBB18_23
.LBB18_20:
	str	x5, [x19]
.LBB18_21:
	lsl	x13, x4, #2
	ldr	w14, [x10, x13]
	orr	w14, w14, w30
	str	w14, [x10, x13]
.LBB18_22:
	add	x24, x24, #8
	add	x19, x19, #8
	add	x25, x25, #8
	add	x26, x26, #8
	add	x4, x4, #1
	cmp	x4, x12
	b.eq	.LBB18_17
.LBB18_23:
	ldr	x6, [x24]
	ldr	x5, [x19]
	eor	x7, x5, x6
	cbz	x7, .LBB18_22
	ldr	w13, [sp, #68]
	cbz	w13, .LBB18_37
	ldr	x14, [sp, #56]
	ldr	x13, [x14, #888]
	cbz	x13, .LBB18_27
	ldr	w14, [x14, #212]
	sbfiz	w15, w4, #2, #29
	ldr	x20, [sp, #48]
	asr	w14, w14, #1
	ldr	w27, [x20, #92]
	mul	w14, w14, w21
	add	x13, x13, w14, sxtw #1
	add	x13, x13, w15, sxtw #1
	ldp	w15, w14, [x20, #80]
	ldrh	w23, [x13, #2]
	ldrh	w30, [x13, #4]
	cmp	w14, #10
	ldrh	w14, [x13]
	csinc	w15, w15, wzr, eq
	ldrh	w13, [x13, #6]
	sdiv	w14, w14, w15
	sub	w14, w27, w14
	cmp	w14, #255
	sdiv	w23, w23, w15
	csinv	w20, w14, wzr, lo
	cmp	w14, #0
	csinv	w20, w20, wzr, ge
	strb	w20, [sp, #72]
	sub	w23, w27, w23
	strb	w20, [sp, #73]
	cmp	w23, #255
	sdiv	w30, w30, w15
	sub	w20, w27, w30
	sdiv	w13, w13, w15
	csinv	w15, w23, wzr, lo
	cmp	w23, #0
	csinv	w15, w15, wzr, ge
	cmp	w20, #255
	strb	w15, [sp, #74]
	strb	w15, [sp, #75]
	csinv	w15, w20, wzr, lo
	cmp	w20, #0
	sub	w13, w27, w13
	csinv	w15, w15, wzr, ge
	cmp	w13, #255
	orr	w20, w13, w20
	csinv	w27, w13, wzr, lo
	cmp	w13, #0
	orr	w13, w20, w23
	orr	w13, w13, w14
	csinv	w20, w27, wzr, ge
	mvn	w13, w13
	strb	w15, [sp, #76]
	lsr	w14, w13, #31
	strb	w15, [sp, #77]
	strb	w20, [sp, #78]
	strb	w20, [sp, #79]
	b	.LBB18_28
.LBB18_27:
	mov	x13, #-1
	mov	w14, #1
	str	x13, [sp, #72]
.LBB18_28:
	mov	x13, xzr
	and	w11, w14, w11
	b	.LBB18_31
.LBB18_29:
	sub	w15, w15, #1
	cmp	w15, w14
	cset	w14, le
	and	w11, w14, w11
.LBB18_30:
	add	x13, x13, #1
	cmp	x13, #8
	b.eq	.LBB18_37
.LBB18_31:
	ldrb	w14, [x26, x13]
	cbnz	w14, .LBB18_30
	ldrb	w14, [x16, x13]
	ldur	w15, [x29, #-20]
	ldrb	w23, [x25, x13]
	cmp	w15, w14
	b.le	.LBB18_35
	cmp	w15, w23
	b.gt	.LBB18_29
	strb	wzr, [x25, x13]
	ldrb	w14, [x16, x13]
	ldur	w15, [x29, #-20]
	b	.LBB18_29
.LBB18_35:
	cbnz	w23, .LBB18_30
	ldr	x14, [x1, x13, lsl #3]
	bic	x7, x7, x14
	b	.LBB18_30
.LBB18_37:
	mov	x13, xzr
	mov	w14, wzr
	mov	w30, wzr
	b	.LBB18_40
.LBB18_38:
	lsl	w15, w9, w23
	orr	w8, w8, w15
.LBB18_39:
	add	x13, x13, #1
	cmp	x13, #8
	b.eq	.LBB18_43
.LBB18_40:
	ldr	x15, [x1, x13, lsl #3]
	tst	x15, x7
	b.eq	.LBB18_39
	ldrb	w20, [x26, x13]
	ldr	w23, [x2, x13, lsl #2]
	ldrb	w27, [x25, x13]
	ldr	x20, [x17, x20, lsl #3]
	lsr	x22, x5, x23
	lsr	x23, x6, x23
	lsl	w22, w22, #5
	and	x22, x22, #0x3e0
	bfxil	x22, x23, #0, #5
	add	x20, x20, x27, lsl #10
	add	w27, w27, #1
	ldrb	w20, [x20, x22]
	ldrb	w22, [x3, x13]
	strb	w27, [x25, x13]
	ldrb	w23, [x26, x13]
	lsl	w20, w20, w22
	ldr	w28, [x0, x23, lsl #2]
	orr	w30, w20, w30
	cmp	w28, w27, uxtb
	b.gt	.LBB18_38
	add	x20, x13, #1
	bic	x14, x5, x15
	and	x15, x15, x6
	strb	wzr, [x25, x13]
	strb	wzr, [x26, x13]
	cmp	x13, #7
	orr	x5, x14, x15
	mov	w14, #1
	mov	x13, x20
	b.ne	.LBB18_40
	b	.LBB18_20
.LBB18_43:
	tbz	w14, #0, .LBB18_21
	b	.LBB18_20
.LBB18_44:
	mov	w8, wzr
	mov	w11, #1
.LBB18_45:
	mvn	w9, w11
	ldr	w12, [sp, #8]
	and	w9, w9, #0x1
	orr	w8, w8, w9
	and	w9, w11, #0x1
	cmp	w12, #2
	b.ne	.LBB18_47
	ldr	x10, [sp, #48]
	strb	w8, [x10, #111]
	strb	w9, [x10, #105]
	b	.LBB18_48
.LBB18_47:
	ldr	x10, [sp, #48]
	strb	w8, [x10, #110]
	strb	w9, [x10, #104]
.LBB18_48:
	ldr	x13, [sp, #56]
	ldr	w9, [x13, #1784]
	cmp	w9, #2
	b.lt	.LBB18_150
	adrp	x9, .L.str.111
	adrp	x10, .L.str.110
	add	x9, x9, :lo12:.L.str.111
	add	x10, x10, :lo12:.L.str.110
	cmp	w12, #2
	adrp	x11, .L.str.109
	add	x11, x11, :lo12:.L.str.109
	csel	x9, x10, x9, eq
	cmp	w12, #3
	adrp	x10, .L.str.113
	csel	x2, x11, x9, eq
	adrp	x9, .L.str.112
	add	x9, x9, :lo12:.L.str.112
	add	x10, x10, :lo12:.L.str.113
	tst	w8, #0xff
	adrp	x1, .L.str.108
	ldp	w4, w5, [x29, #-20]
	ldr	x0, [x13]
	csel	x3, x10, x9, eq
	add	x1, x1, :lo12:.L.str.108
	bl	_dev_info
	b	.LBB18_150
.LBB18_50:
	ldp	w9, w11, [x3]
	ldr	w10, [x3, #8]
	ldr	w8, [x21, #188]
	ldr	x24, [x1, #960]
	ldr	x25, [x1, #1032]
	stp	w9, w10, [x29, #-20]
	ldr	x26, [x1, #1176]
	stur	w11, [x29, #-12]
	ldr	x12, [x1, #1520]
	ldr	x9, [x1, #1528]
	ldrb	w10, [x3, #77]
	ldr	x27, [x1, #1248]
	stur	x12, [x29, #-32]
	stp	x12, x9, [x29, #-48]
	cbz	w10, .LBB18_108
	ldrb	w9, [x3, #104]
	cbz	w9, .LBB18_109
	ldrb	w9, [x3, #105]
	mov	w22, #1
	cbz	w9, .LBB18_110
	mov	w9, #257
	str	wzr, [x3, #12]
	strb	w22, [x3, #106]
	mov	w22, wzr
	strh	w9, [x3, #104]
	ldr	w9, [x21, #188]
	str	w9, [sp, #44]
	b	.LBB18_111
.LBB18_54:
	mov	w17, wzr
	b	.LBB18_56
.LBB18_55:
	mov	w17, #1
.LBB18_56:
	ldp	w14, w13, [x21, #188]
	cmp	w13, #0
	str	w14, [sp, #20]
	cinc	w16, w13, lt
	lsr	w14, w14, #3
	asr	w15, w16, #1
	cmp	w2, #2
	b.ne	.LBB18_58
	mov	w16, wzr
	b	.LBB18_59
.LBB18_58:
	mul	w16, w15, w14
	sbfiz	x16, x16, #3, #32
	add	x9, x9, x16
	add	x10, x10, x16
	add	x11, x11, x16
	add	x12, x12, x16
	mov	w16, w15
	mov	w15, w13
.LBB18_59:
	mov	w2, #1
	cmp	w16, w15
	b.ge	.LBB18_105
	cmp	w14, #1
	adrp	x7, _8_8bit_mask
	adrp	x27, .L__const.get_normal_panel_auto_data.offset
	adrp	x28, .L__const.get_normal_panel_soft_tcon_auto_data.shift_table
	mov	w1, wzr
	csinc	w5, w14, wzr, gt
	add	x7, x7, :lo12:_8_8bit_mask
	sub	x24, x29, #56
	sub	x25, x29, #48
	sub	x26, x29, #20
	mov	w3, #1
	add	x27, x27, :lo12:.L__const.get_normal_panel_auto_data.offset
	add	x28, x28, :lo12:.L__const.get_normal_panel_soft_tcon_auto_data.shift_table
	str	x21, [sp, #32]
	str	w17, [sp, #68]
	str	w15, [sp, #16]
	b	.LBB18_62
.LBB18_61:
	ldr	w16, [sp, #40]
	ldr	w15, [sp, #16]
	ldr	x21, [sp, #32]
	add	w16, w16, #1
	cmp	w16, w15
	b.eq	.LBB18_106
.LBB18_62:
	ldr	w14, [x21, #268]
	mov	w13, w16
	cbz	w14, .LBB18_64
	ldr	w13, [x21, #192]
	mvn	w14, w16
	add	w13, w13, w14
.LBB18_64:
	ldr	w14, [sp, #20]
	str	w16, [sp, #40]
	cmp	w14, #8
	b.lo	.LBB18_61
	ldr	x14, [x21, #120]
	mov	w19, wzr
	ldr	w15, [sp, #12]
	ldr	w14, [x14, #104]
	mul	w13, w13, w15
	ldr	x15, [sp, #24]
	mul	w14, w14, w8
	add	x13, x15, x13
	add	x21, x13, x14
	b	.LBB18_68
.LBB18_66:
	ldr	w17, [sp, #68]
	mov	w13, #2
	strh	w16, [x21]
.LBB18_67:
	add	x21, x21, x13
	add	x9, x9, #8
	add	x10, x10, #8
	add	x11, x11, #8
	add	x12, x12, #8
	add	w19, w19, #1
	cmp	w19, w5
	b.eq	.LBB18_61
.LBB18_68:
	ldr	x14, [x9]
	ldr	x30, [x10]
	eor	x6, x30, x14
	cbz	x6, .LBB18_72
	cbz	w17, .LBB18_88
	ldr	x15, [sp, #56]
	ldr	x13, [x15, #888]
	cbz	x13, .LBB18_78
	ldr	w16, [x15, #212]
	sbfiz	w17, w19, #2, #29
	ldr	w15, [sp, #40]
	asr	w16, w16, #1
	mul	w16, w16, w15
	ldr	x15, [sp, #48]
	add	x13, x13, w16, sxtw #1
	ldr	w4, [x15, #92]
	add	x13, x13, w17, sxtw #1
	ldp	w17, w16, [x15, #80]
	cmp	w16, #10
	ldrh	w16, [x13]
	csinc	w17, w17, wzr, eq
	sdiv	w16, w16, w17
	sub	w16, w4, w16
	cmp	w16, #255
	csinv	w20, w16, wzr, lo
	cmp	w16, #0
	csinv	w20, w20, wzr, ge
	sturb	w20, [x29, #-56]
	sturb	w20, [x29, #-55]
	ldrh	w20, [x13, #2]
	sdiv	w20, w20, w17
	sub	w20, w4, w20
	cmp	w20, #255
	csinv	w22, w20, wzr, lo
	cmp	w20, #0
	csinv	w22, w22, wzr, ge
	sturb	w22, [x29, #-54]
	sturb	w22, [x29, #-53]
	ldrh	w22, [x13, #4]
	sdiv	w22, w22, w17
	sub	w22, w4, w22
	cmp	w22, #255
	csinv	w23, w22, wzr, lo
	cmp	w22, #0
	csinv	w23, w23, wzr, ge
	sturb	w23, [x29, #-52]
	sturb	w23, [x29, #-51]
	ldrh	w13, [x13, #6]
	sdiv	w13, w13, w17
	sub	w13, w4, w13
	cmp	w13, #255
	orr	w17, w13, w22
	csinv	w4, w13, wzr, lo
	cmp	w13, #0
	orr	w13, w17, w20
	csinv	w17, w4, wzr, ge
	orr	w13, w13, w16
	mvn	w13, w13
	lsr	w13, w13, #31
	sturb	w17, [x29, #-50]
	sturb	w17, [x29, #-49]
	b	.LBB18_79
.LBB18_72:
	cmp	w8, #4
	b.eq	.LBB18_75
	cmp	w8, #2
	b.ne	.LBB18_77
	ldrb	w13, [x21, #1]
	ldrb	w14, [x21, #3]
	lsl	w15, w13, #8
	mov	w13, #4
	lsl	w14, w14, #8
	strh	w15, [x21]
	strh	w14, [x21, #2]
	b	.LBB18_67
.LBB18_75:
	ldr	w13, [sp, #44]
	cbz	w13, .LBB18_104
	ldr	x13, [sp, #32]
	mov	w16, #255
	ldr	w15, [x21]
	ldr	x13, [x13, #120]
	ldp	w13, w14, [x13, #96]
	lsl	w14, w16, w14
	lsl	w13, w16, w13
	orr	w13, w13, w14
	bic	w14, w15, w13
	b	.LBB18_101
.LBB18_77:
	mov	w13, #2
	strh	wzr, [x21]
	b	.LBB18_67
.LBB18_78:
	mov	x15, #-1
	mov	w13, #1
	stur	x15, [x29, #-56]
.LBB18_79:
	mov	x16, xzr
	and	w3, w13, w3
	b	.LBB18_82
.LBB18_80:
	sub	w17, w17, #1
	cmp	w17, w13
	cset	w13, le
	and	w3, w13, w3
.LBB18_81:
	add	x16, x16, #1
	cmp	x16, #8
	b.eq	.LBB18_88
.LBB18_82:
	ldrb	w13, [x12, x16]
	cbnz	w13, .LBB18_81
	ldrb	w13, [x24, x16]
	ldur	w17, [x29, #-20]
	ldrb	w4, [x11, x16]
	cmp	w17, w13
	b.le	.LBB18_86
	cmp	w17, w4
	b.gt	.LBB18_80
	strb	wzr, [x11, x16]
	ldrb	w13, [x24, x16]
	ldur	w17, [x29, #-20]
	b	.LBB18_80
.LBB18_86:
	cbnz	w4, .LBB18_81
	ldr	x13, [x7, x16, lsl #3]
	bic	x6, x6, x13
	b	.LBB18_81
.LBB18_88:
	mov	x17, xzr
	mov	w4, wzr
	mov	w16, wzr
	b	.LBB18_91
.LBB18_89:
	lsl	w13, w2, w23
	orr	w1, w1, w13
.LBB18_90:
	add	x17, x17, #1
	cmp	x17, #8
	b.eq	.LBB18_94
.LBB18_91:
	ldr	x13, [x7, x17, lsl #3]
	tst	x13, x6
	b.eq	.LBB18_90
	ldrb	w20, [x12, x17]
	ldr	w22, [x27, x17, lsl #2]
	ldrb	w23, [x11, x17]
	ldr	x20, [x25, x20, lsl #3]
	lsr	x15, x30, x22
	lsr	x22, x14, x22
	lsl	w15, w15, #5
	and	x15, x15, #0x3e0
	bfxil	x15, x22, #0, #5
	add	x20, x20, x23, lsl #10
	add	w22, w23, #1
	ldrb	w15, [x20, x15]
	strb	w22, [x11, x17]
	ldrb	w23, [x12, x17]
	ldrb	w20, [x28, x17]
	ldr	w0, [x26, x23, lsl #2]
	lsl	w15, w15, w20
	orr	w16, w16, w15
	cmp	w0, w22, uxtb
	b.gt	.LBB18_89
	add	x15, x17, #1
	bic	x0, x30, x13
	and	x13, x13, x14
	strb	wzr, [x11, x17]
	strb	wzr, [x12, x17]
	cmp	x17, #7
	orr	x30, x0, x13
	mov	w4, #1
	mov	x17, x15
	b.ne	.LBB18_91
	b	.LBB18_95
.LBB18_94:
	tbz	w4, #0, .LBB18_96
.LBB18_95:
	str	x30, [x10]
.LBB18_96:
	cmp	w8, #4
	b.eq	.LBB18_99
	cmp	w8, #2
	b.ne	.LBB18_66
	lsr	w14, w16, #8
	ldr	w17, [sp, #68]
	mov	w13, #4
	strb	w16, [x21, #2]
	b	.LBB18_103
.LBB18_99:
	ldr	w13, [sp, #44]
	cbz	w13, .LBB18_102
	ldr	x17, [sp, #32]
	mov	w0, #255
	ldr	w14, [x21]
	and	w15, w16, #0xff00
	ldr	x13, [x17, #120]
	ldr	w13, [x13, #100]
	lsl	w13, w0, w13
	bic	w13, w14, w13
	str	w13, [x21]
	ldr	x14, [x17, #120]
	ldr	w14, [x14, #100]
	sub	w14, w14, #8
	lsl	w14, w15, w14
	and	w15, w16, #0xff
	orr	w13, w14, w13
	str	w13, [x21]
	ldr	x14, [x17, #120]
	ldr	w14, [x14, #96]
	lsl	w14, w0, w14
	bic	w13, w13, w14
	str	w13, [x21]
	ldr	x14, [x17, #120]
	ldr	w17, [sp, #68]
	ldr	w14, [x14, #96]
	lsl	w14, w15, w14
	orr	w14, w14, w13
.LBB18_101:
	mov	w13, #4
	str	w14, [x21]
	b	.LBB18_67
.LBB18_102:
	lsr	w14, w16, #8
	ldr	w17, [sp, #68]
	mov	w13, #8
	strb	w16, [x21, #4]
.LBB18_103:
	strb	w14, [x21]
	b	.LBB18_67
.LBB18_104:
	ldp	w13, w14, [x21]
	and	w15, w13, #0xffffff00
	and	w14, w14, #0xffffff00
	mov	w13, #8
	stp	w15, w14, [x21]
	b	.LBB18_67
.LBB18_105:
	mov	w1, wzr
	mov	w3, #1
.LBB18_106:
	mvn	w8, w3
	ldr	w11, [sp, #8]
	and	w8, w8, #0x1
	and	w9, w3, #0x1
	orr	w8, w1, w8
	cmp	w11, #2
	b.ne	.LBB18_148
.LBB18_107:
	ldr	x10, [sp, #48]
	strb	w8, [x10, #111]
	strb	w9, [x10, #105]
	b	.LBB18_149
.LBB18_108:
	mov	w22, wzr
	b	.LBB18_110
.LBB18_109:
	mov	w22, #1
.LBB18_110:
	str	w8, [sp, #44]
.LBB18_111:
	ldr	w9, [x21, #192]
	ldr	w11, [sp, #44]
	cmp	w9, #0
	cinc	w10, w9, lt
	lsr	w28, w11, #3
	asr	w11, w10, #1
	cmp	w2, #2
	b.ne	.LBB18_113
	mov	w12, wzr
	b	.LBB18_114
.LBB18_113:
	mul	w10, w11, w28
	mov	w12, w11
	mov	w11, w9
	sbfiz	x10, x10, #3, #32
	add	x24, x24, x10
	add	x25, x25, x10
	add	x26, x26, x10
	add	x27, x27, x10
.LBB18_114:
	ldr	w10, [x21, #268]
	lsr	w19, w8, #2
	cbz	w10, .LBB18_116
	sub	w8, w9, w11
	sub	w9, w11, w12
	ldr	x20, [sp, #24]
	mov	w1, wzr
	mul	w8, w8, w19
	mov	w23, w11
	mul	w9, w9, w19
	str	w28, [sp, #68]
	add	x0, x20, x8
	mov	w28, w12
	sxtw	x2, w9
	bl	memset
	ldr	w8, [x21, #192]
	mov	w13, w28
	mvn	w9, w13
	ldr	w28, [sp, #68]
	add	w8, w8, w9
	mul	w8, w8, w19
	neg	w19, w19
	add	x21, x20, x8
	b	.LBB18_117
.LBB18_116:
	sub	w8, w11, w12
	mul	w9, w12, w19
	ldr	x10, [sp, #24]
	mov	w1, wzr
	mul	w8, w8, w19
	mov	w23, w11
	mov	w20, w12
	add	x21, x10, w9, sxtw
	sxtw	x2, w8
	mov	x0, x21
	bl	memset
	mov	w13, w20
.LBB18_117:
	mov	w9, #1
	cmp	w23, w13
	b.le	.LBB18_146
	sxtw	x10, w19
	cmp	w28, #1
	adrp	x14, _8_8bit_mask
	adrp	x0, .L__const.get_normal_panel_auto_data.offset
	adrp	x1, .L__const.get_normal_panel_auto_data.shift_table
	mov	w8, wzr
	str	x10, [sp, #32]
	csinc	w12, w28, wzr, gt
	add	x14, x14, :lo12:_8_8bit_mask
	sub	x15, x29, #56
	sub	x16, x29, #48
	sub	x17, x29, #20
	mov	w10, #1
	add	x0, x0, :lo12:.L__const.get_normal_panel_auto_data.offset
	add	x1, x1, :lo12:.L__const.get_normal_panel_auto_data.shift_table
	mov	w19, w22
	mov	w11, w23
	str	w23, [sp, #40]
	b	.LBB18_120
.LBB18_119:
	ldr	x11, [sp, #32]
	ldr	w13, [sp, #68]
	add	x21, x21, x11
	ldr	w11, [sp, #40]
	add	w13, w13, #1
	cmp	w13, w11
	b.eq	.LBB18_147
.LBB18_120:
	ldr	w11, [sp, #44]
	str	w13, [sp, #68]
	cmp	w11, #8
	b.lo	.LBB18_119
	mov	x2, xzr
	b	.LBB18_125
.LBB18_122:
	str	x3, [x25]
.LBB18_123:
	mov	w22, w19
	strh	w6, [x21, x2, lsl #1]
.LBB18_124:
	add	x24, x24, #8
	add	x25, x25, #8
	add	x26, x26, #8
	add	x27, x27, #8
	add	x2, x2, #1
	cmp	x2, x12
	b.eq	.LBB18_119
.LBB18_125:
	ldr	x4, [x24]
	ldr	x3, [x25]
	eor	x5, x3, x4
	cbz	x5, .LBB18_124
	cbz	w22, .LBB18_139
	ldr	x11, [sp, #56]
	ldr	x6, [x11, #888]
	cbz	x6, .LBB18_129
	ldr	w13, [x11, #212]
	sbfiz	w7, w2, #2, #29
	ldr	w11, [sp, #68]
	asr	w13, w13, #1
	mul	w13, w13, w11
	ldr	x11, [sp, #48]
	add	x13, x6, w13, sxtw #1
	ldr	w20, [x11, #92]
	add	x13, x13, w7, sxtw #1
	ldp	w7, w6, [x11, #80]
	cmp	w6, #10
	ldrh	w6, [x13]
	csinc	w7, w7, wzr, eq
	sdiv	w6, w6, w7
	sub	w6, w20, w6
	cmp	w6, #255
	csinv	w22, w6, wzr, lo
	cmp	w6, #0
	csinv	w22, w22, wzr, ge
	sturb	w22, [x29, #-56]
	sturb	w22, [x29, #-55]
	ldrh	w22, [x13, #2]
	sdiv	w22, w22, w7
	sub	w22, w20, w22
	cmp	w22, #255
	csinv	w23, w22, wzr, lo
	cmp	w22, #0
	csinv	w23, w23, wzr, ge
	sturb	w23, [x29, #-54]
	sturb	w23, [x29, #-53]
	ldrh	w23, [x13, #4]
	sdiv	w23, w23, w7
	sub	w23, w20, w23
	cmp	w23, #255
	csinv	w30, w23, wzr, lo
	cmp	w23, #0
	csinv	w30, w30, wzr, ge
	sturb	w30, [x29, #-52]
	sturb	w30, [x29, #-51]
	ldrh	w13, [x13, #6]
	sdiv	w13, w13, w7
	sub	w13, w20, w13
	cmp	w13, #255
	orr	w7, w13, w23
	csinv	w20, w13, wzr, lo
	cmp	w13, #0
	orr	w13, w7, w22
	csinv	w20, w20, wzr, ge
	orr	w13, w13, w6
	mvn	w13, w13
	lsr	w7, w13, #31
	sturb	w20, [x29, #-50]
	sturb	w20, [x29, #-49]
	b	.LBB18_130
.LBB18_129:
	mov	x11, #-1
	mov	w7, #1
	stur	x11, [x29, #-56]
.LBB18_130:
	mov	x6, xzr
	and	w10, w7, w10
	b	.LBB18_133
.LBB18_131:
	sub	w13, w23, #1
	cmp	w13, w7
	cset	w13, le
	and	w10, w13, w10
.LBB18_132:
	add	x6, x6, #1
	cmp	x6, #8
	b.eq	.LBB18_139
.LBB18_133:
	ldrb	w13, [x27, x6]
	cbnz	w13, .LBB18_132
	ldrb	w7, [x15, x6]
	ldur	w23, [x29, #-20]
	ldrb	w13, [x26, x6]
	cmp	w23, w7
	b.le	.LBB18_137
	cmp	w23, w13
	b.gt	.LBB18_131
	strb	wzr, [x26, x6]
	ldrb	w7, [x15, x6]
	ldur	w23, [x29, #-20]
	b	.LBB18_131
.LBB18_137:
	cbnz	w13, .LBB18_132
	ldr	x13, [x14, x6, lsl #3]
	bic	x5, x5, x13
	b	.LBB18_132
.LBB18_139:
	mov	x7, xzr
	mov	w23, wzr
	mov	w6, wzr
	b	.LBB18_142
.LBB18_140:
	lsl	w11, w9, w13
	orr	w8, w8, w11
.LBB18_141:
	add	x7, x7, #1
	cmp	x7, #8
	b.eq	.LBB18_145
.LBB18_142:
	ldr	x30, [x14, x7, lsl #3]
	tst	x30, x5
	b.eq	.LBB18_141
	ldrb	w13, [x27, x7]
	ldr	w20, [x0, x7, lsl #2]
	ldrb	w22, [x26, x7]
	ldr	x13, [x16, x13, lsl #3]
	lsr	x11, x3, x20
	lsr	x20, x4, x20
	lsl	w11, w11, #5
	and	x11, x11, #0x3e0
	bfxil	x11, x20, #0, #5
	add	x13, x13, x22, lsl #10
	add	w20, w22, #1
	ldrb	w22, [x1, x7]
	ldrb	w11, [x13, x11]
	strb	w20, [x26, x7]
	ldrb	w13, [x27, x7]
	lsl	w11, w11, w22
	ldr	w28, [x17, x13, lsl #2]
	orr	w6, w6, w11
	cmp	w28, w20, uxtb
	b.gt	.LBB18_140
	add	x11, x7, #1
	bic	x13, x3, x30
	and	x3, x30, x4
	strb	wzr, [x26, x7]
	strb	wzr, [x27, x7]
	cmp	x7, #7
	orr	x3, x13, x3
	mov	w23, #1
	mov	x7, x11
	b.ne	.LBB18_142
	b	.LBB18_122
.LBB18_145:
	tbz	w23, #0, .LBB18_123
	b	.LBB18_122
.LBB18_146:
	mov	w8, wzr
	mov	w10, #1
.LBB18_147:
	mvn	w9, w10
	ldr	w11, [sp, #8]
	and	w9, w9, #0x1
	orr	w8, w8, w9
	and	w9, w10, #0x1
	cmp	w11, #2
	b.eq	.LBB18_107
.LBB18_148:
	ldr	x10, [sp, #48]
	strb	w8, [x10, #110]
	strb	w9, [x10, #104]
.LBB18_149:
	ldr	x12, [sp, #56]
	ldr	w9, [x12, #1784]
	cmp	w9, #2
	b.ge	.LBB18_152
.LBB18_150:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB18_153
	ldp	x20, x19, [sp, #224]
	ldp	x22, x21, [sp, #208]
	ldp	x24, x23, [sp, #192]
	ldp	x26, x25, [sp, #176]
	ldp	x28, x27, [sp, #160]
	ldp	x29, x30, [sp, #144]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #240
	ret
.LBB18_152:
	adrp	x9, .L.str.111
	adrp	x10, .L.str.110
	add	x9, x9, :lo12:.L.str.111
	add	x10, x10, :lo12:.L.str.110
	cmp	w11, #2
	adrp	x1, .L.str.114
	csel	x9, x10, x9, eq
	adrp	x10, .L.str.109
	add	x10, x10, :lo12:.L.str.109
	cmp	w11, #3
	ldp	w4, w5, [x29, #-20]
	ldr	x0, [x12]
	csel	x2, x10, x9, eq
	and	w3, w8, #0xff
	ldur	w6, [x29, #-12]
	add	x1, x1, :lo12:.L.str.114
	bl	_dev_info
	b	.LBB18_150
.LBB18_153:
	bl	__stack_chk_fail
.Lfunc_end18:
	.size	get_auto_data, .Lfunc_end18-get_auto_data

	.p2align	2
	.type	get_full_or_part_data,@function
get_full_or_part_data:
	sub	sp, sp, #256
	str	x30, [x18], #8
	adrp	x8, global_ebc
	stp	x22, x21, [sp, #224]
	stp	x29, x30, [sp, #160]
	add	x29, sp, #160
	stp	x28, x27, [sp, #176]
	ldr	x22, [x8, :lo12:global_ebc]
	mov	w8, #34596
	add	x14, x1, x8
	stp	x26, x25, [sp, #192]
	stp	x24, x23, [sp, #208]
	ldr	w9, [x22, #272]
	stp	x20, x19, [sp, #240]
	str	x0, [sp, #32]
	stur	x1, [x29, #-24]
	str	x14, [sp, #80]
	str	w2, [sp, #8]
	cbz	w9, .LBB19_3
	ldr	x9, [x1, #1456]
	mov	x10, #1024
	ldr	x8, [x1, #1464]
	mov	x11, #1538
	ldr	x12, [x22, #120]
	movk	x10, #3080, lsl #16
	ldr	x24, [x9, #8]
	movk	x11, #3594, lsl #16
	ldp	w23, w9, [x22, #188]
	movk	x10, #5136, lsl #32
	movk	x11, #5650, lsl #32
	ldr	x20, [x8, #8]
	movk	x10, #7192, lsl #48
	ldr	w25, [x14]
	movk	x11, #7706, lsl #48
	cmp	w9, #0
	ldr	w8, [x14, #12]
	cinc	w13, w9, lt
	lsr	w19, w23, #3
	ldr	x21, [x1, #1520]
	asr	w13, w13, #1
	ldrb	w27, [x14, #77]
	cmp	w2, #2
	ldr	w12, [x12, #120]
	stp	x11, x10, [x29, #-16]
	b.ne	.LBB19_6
	mov	w22, wzr
	b	.LBB19_7
.LBB19_3:
	ldr	w8, [x22, #264]
	cmp	w8, #230
	b.ne	.LBB19_39
	ldr	x8, [x22, #120]
	sub	x12, x29, #8
	ldp	w16, w3, [x22, #188]
	ldr	x10, [x1, #1464]
	mov	w0, #1024
	ldr	w9, [x8, #120]
	mov	w4, #2060
	ldr	x11, [x1, #1456]
	movk	w0, #3080, lsl #16
	ldr	x15, [sp, #80]
	stur	w16, [x29, #-48]
	stur	w9, [x29, #-64]
	ldr	w9, [x8, #116]
	sub	x8, x29, #16
	movk	w4, #4, lsl #16
	ldr	x10, [x10, #8]
	stur	w0, [x29, #-8]
	cmp	w9, #0
	ldr	x11, [x11, #8]
	csel	x13, x12, x8, eq
	cmp	w3, #0
	lsr	w8, w16, #2
	cinc	w16, w3, lt
	ldr	w14, [x15]
	asr	w7, w16, #1
	ldr	w17, [x15, #12]
	cmp	w2, #2
	ldr	x12, [x1, #1520]
	stur	w4, [x29, #-16]
	ldrb	w15, [x15, #77]
	ldr	w16, [x22, #260]
	stur	w16, [x29, #-32]
	b.ne	.LBB19_42
	mov	w0, wzr
	b	.LBB19_43
.LBB19_6:
	mul	w10, w13, w19
	mov	w22, w13
	mov	w13, w9
	sbfiz	x10, x10, #3, #32
	add	x20, x20, x10
	add	x24, x24, x10
.LBB19_7:
	subs	w9, w13, w22
	sub	w26, w25, w8
	ldr	x8, [sp, #32]
	mul	w10, w22, w12
	mul	w2, w9, w12
	ldr	w28, [x1, #1568]
	mov	w1, wzr
	stp	w12, w13, [sp, #16]
	add	x0, x8, x10
	bl	memset
	ldr	w15, [sp, #20]
	str	w26, [sp, #4]
	cmp	w15, w22
	b.le	.LBB19_33
	lsl	w8, w26, #10
	cmp	w19, #1
	mov	x16, xzr
	sub	w10, w25, #1
	add	x0, x21, w8, sxtw
	csinc	w8, w19, wzr, gt
	ubfx	w11, w28, #2, #1
	lsl	x12, x8, #3
	mov	w8, #1
	sub	x5, x29, #16
	sub	x6, x29, #8
	mov	w7, #858993459
	mov	w17, #255
	mov	x1, x0
	mov	x2, x0
	mov	x3, x0
	ldur	x30, [x29, #-24]
	str	w28, [sp, #48]
	ldr	w14, [sp, #16]
	str	w23, [sp, #12]
	b	.LBB19_11
.LBB19_9:
	ldp	w23, w14, [sp, #12]
	add	x24, x24, x6
	add	x20, x20, x6
	ldr	w15, [sp, #20]
	sub	x5, x29, #16
	ldr	x16, [sp, #24]
	sub	x6, x29, #8
	mov	w7, #858993459
.LBB19_10:
	add	w22, w22, #1
	cmp	w22, w15
	b.eq	.LBB19_34
.LBB19_11:
	ldr	x13, [sp, #32]
	mul	w9, w22, w14
	tst	w22, #0x1
	csel	x4, x6, x5, eq
	add	x9, x13, x9
	csel	x16, x9, x16, eq
	cinv	w9, w7, ne
	cmp	w23, #8
	str	w9, [sp, #44]
	b.lo	.LBB19_10
	ldrb	w14, [x4, #2]
	mov	w9, #3
	ldrb	w13, [x4, #1]
	mov	x6, xzr
	ldrb	w15, [x4, #3]
	str	x16, [sp, #24]
	stur	x14, [x29, #-40]
	lsl	w14, w9, w14
	ldrb	w7, [x4, #4]
	stur	x13, [x29, #-32]
	lsl	w13, w9, w13
	ldrb	w19, [x4, #5]
	str	w14, [sp, #72]
	lsl	w14, w9, w15
	ldrb	w5, [x4, #7]
	stur	x15, [x29, #-48]
	str	w13, [sp, #76]
	ldrb	w13, [x4, #6]
	str	w14, [sp, #68]
	lsl	w14, w9, w7
	stur	x7, [x29, #-56]
	stur	x13, [x29, #-72]
	lsl	w13, w9, w13
	str	w14, [sp, #64]
	lsl	w14, w9, w19
	lsl	w9, w9, w5
	stur	x19, [x29, #-64]
	str	w14, [sp, #60]
	stp	w9, w13, [sp, #52]
	mov	x9, x16
	b	.LBB19_16
.LBB19_13:
	ldr	w23, [sp, #44]
.LBB19_14:
	lsr	x14, x26, #6
	lsl	w13, w26, #2
	and	x14, x14, #0x3e0
	and	x13, x13, #0x3e0
	bfxil	x14, x16, #11, #5
	lsr	x15, x26, #14
	bfxil	x13, x16, #3, #5
	and	x15, x15, #0x3e0
	bfxil	x15, x16, #19, #5
	ldur	x21, [x29, #-32]
	ldrb	w14, [x3, x14]
	lsr	x19, x26, #22
	ldrb	w13, [x3, x13]
	and	x19, x19, #0x3e0
	ldrb	w7, [x4]
	bfxil	x19, x16, #27, #5
	ldrb	w15, [x2, x15]
	lsl	w14, w14, w21
	ldur	x21, [x29, #-40]
	lsl	w13, w13, w7
	lsr	x7, x26, #30
	orr	w13, w14, w13
	ldrb	w14, [x2, x19]
	lsl	w15, w15, w21
	lsr	x19, x26, #46
	orr	w13, w13, w15
	lsr	x15, x26, #38
	lsr	x21, x26, #54
	and	x7, x7, #0x3e0
	and	x15, x15, #0x3e0
	and	x19, x19, #0x3e0
	and	x21, x21, #0x3e0
	bfxil	x7, x16, #35, #5
	bfxil	x15, x16, #43, #5
	bfxil	x19, x16, #51, #5
	bfxil	x21, x16, #59, #5
	ldur	x16, [x29, #-48]
	ldrb	w7, [x1, x7]
	ldrb	w15, [x1, x15]
	lsl	w14, w14, w16
	ldrb	w16, [x0, x19]
	orr	w13, w13, w14
	ldur	x14, [x29, #-56]
	lsl	w14, w7, w14
	ldrb	w7, [x0, x21]
	orr	w13, w13, w14
	ldur	x14, [x29, #-64]
	lsl	w14, w15, w14
	ldr	w15, [x9]
	orr	w13, w13, w14
	ldur	x14, [x29, #-72]
	lsl	w14, w16, w14
	orr	w13, w13, w14
	lsl	w14, w7, w5
	orr	w13, w13, w14
	and	w13, w13, w23
	orr	w13, w13, w15
	str	w13, [x9]
.LBB19_15:
	add	x6, x6, #8
	add	x9, x9, #4
	cmp	x12, x6
	b.eq	.LBB19_9
.LBB19_16:
	ldr	x26, [x24, x6]
	ldr	x16, [x20, x6]
	and	x19, x26, #0xf8f8f8f8f8f8f8f8
	cbz	w27, .LBB19_19
	ldr	x13, [x30, #888]
	cbz	x13, .LBB19_23
	ldr	w7, [x30, #212]
	asr	w23, w6, #1
	ldr	x15, [sp, #80]
	sbfiz	x23, x23, #1, #32
	orr	x14, x23, #0x4
	asr	w7, w7, #1
	mul	w7, w7, w22
	add	x13, x13, w7, sxtw #1
	ldp	w28, w7, [x15, #80]
	ldrh	w30, [x13, x23]
	ldrh	w14, [x13, x14]
	ldr	w15, [x15, #92]
	cmp	w7, #10
	csinc	w7, w28, wzr, eq
	sdiv	w28, w30, w7
	orr	x30, x23, #0x2
	orr	x23, x23, #0x6
	ldrh	w30, [x13, x30]
	ldrh	w13, [x13, x23]
	sub	w28, w15, w28
	cmp	w28, #255
	sdiv	w30, w30, w7
	csel	w23, w28, w17, lo
	cmp	w28, #0
	csel	w23, w17, w23, lt
	sub	w21, w15, w30
	cmp	w21, #255
	sdiv	w14, w14, w7
	sub	w14, w15, w14
	sdiv	w13, w13, w7
	csel	w7, w21, w17, lo
	cmp	w21, #0
	csel	w30, w17, w7, lt
	cmp	w14, #255
	csel	w7, w14, w17, lo
	cmp	w14, #0
	csel	w7, w17, w7, lt
	sub	w13, w15, w13
	orr	w14, w13, w14
	cmp	w13, #255
	orr	w14, w14, w21
	csel	w15, w13, w17, lo
	orr	w14, w14, w28
	cmp	w13, #0
	mvn	w13, w14
	csel	w28, w17, w15, lt
	lsr	w13, w13, #31
	b	.LBB19_24
.LBB19_19:
	ldr	w13, [sp, #48]
	tbnz	w13, #2, .LBB19_13
	eor	x7, x19, x16
	cbz	x7, .LBB19_15
	ldrb	w13, [x4]
	mov	w14, #3
	tst	w7, #0xff
	ldr	w19, [sp, #68]
	lsl	w13, w14, w13
	ldp	w15, w14, [sp, #72]
	csel	w13, wzr, w13, eq
	tst	x7, #0xff00
	csel	w14, wzr, w14, eq
	tst	x7, #0xff0000
	csel	w15, wzr, w15, eq
	tst	x7, #0xff000000
	orr	w14, w15, w14
	ldr	w15, [sp, #64]
	csel	w19, wzr, w19, eq
	tst	x7, #0xff00000000
	orr	w14, w14, w19
	ldr	w19, [sp, #60]
	csel	w15, wzr, w15, eq
	tst	x7, #0xff0000000000
	orr	w14, w14, w15
	ldr	w15, [sp, #56]
	csel	w19, wzr, w19, eq
	tst	x7, #0xff000000000000
	orr	w14, w14, w19
	csel	w15, wzr, w15, eq
	orr	w14, w14, w15
	lsr	x15, x7, #56
	orr	w23, w14, w13
	cbz	x15, .LBB19_32
	ldr	w13, [sp, #52]
	orr	w23, w23, w13
	b	.LBB19_14
.LBB19_23:
	mov	w13, #1
	mov	w23, #255
	mov	w30, #255
	mov	w7, #255
	mov	w28, #255
.LBB19_24:
	eor	x19, x19, x16
	and	w8, w13, w8
	cmp	w25, w23
	b.le	.LBB19_26
	tst	w19, #0xff
	ldrb	w13, [x4]
	cset	w14, ne
	mov	w15, #3
	orr	w14, w14, w11
	lsl	w3, w23, #10
	lsl	w13, w15, w13
	cmp	w14, #0
	csel	w13, w13, wzr, ne
	tst	x19, #0xff00
	cset	w14, ne
	ldur	x15, [x29, #-24]
	orr	w14, w14, w11
	cmp	w14, #0
	ldr	w14, [sp, #76]
	ldr	x15, [x15, #1520]
	csel	w14, w14, wzr, ne
	cmp	w10, w23
	add	x3, x15, x3
	cset	w15, le
	orr	w23, w13, w14
	and	w8, w15, w8
	cmp	w25, w30
	b.gt	.LBB19_27
	b	.LBB19_28
.LBB19_26:
	mov	w23, wzr
	cmp	w25, w30
	b.le	.LBB19_28
.LBB19_27:
	tst	x19, #0xff0000
	ldur	x14, [x29, #-24]
	cset	w13, ne
	lsl	w2, w30, #10
	orr	w13, w13, w11
	cmp	w13, #0
	ldr	w13, [sp, #72]
	ldr	x14, [x14, #1520]
	csel	w13, w13, wzr, ne
	tst	x19, #0xff000000
	cset	w15, ne
	add	x2, x14, x2
	ldr	w14, [sp, #68]
	orr	w15, w15, w11
	cmp	w15, #0
	orr	w13, w23, w13
	csel	w14, w14, wzr, ne
	cmp	w10, w30
	cset	w15, le
	orr	w23, w13, w14
	and	w8, w15, w8
.LBB19_28:
	cmp	w25, w7
	b.le	.LBB19_30
	tst	x19, #0xff00000000
	ldur	x30, [x29, #-24]
	cset	w13, ne
	lsl	w1, w7, #10
	orr	w13, w13, w11
	cmp	w13, #0
	ldr	w13, [sp, #64]
	ldr	x14, [x30, #1520]
	csel	w13, w13, wzr, ne
	tst	x19, #0xff0000000000
	cset	w15, ne
	add	x1, x14, x1
	ldr	w14, [sp, #60]
	orr	w15, w15, w11
	cmp	w15, #0
	orr	w13, w23, w13
	csel	w14, w14, wzr, ne
	cmp	w10, w7
	cset	w15, le
	orr	w23, w13, w14
	and	w8, w15, w8
	cmp	w25, w28
	b.gt	.LBB19_31
	b	.LBB19_32
.LBB19_30:
	ldur	x30, [x29, #-24]
	cmp	w25, w28
	b.le	.LBB19_32
.LBB19_31:
	tst	x19, #0xff000000000000
	ldr	w15, [sp, #56]
	cset	w13, ne
	ldr	x14, [x30, #1520]
	orr	w13, w13, w11
	lsl	w0, w28, #10
	cmp	w13, #0
	lsr	x13, x19, #56
	csel	w15, w15, wzr, ne
	cmp	x13, #0
	cset	w13, ne
	add	x0, x14, x0
	orr	w13, w13, w11
	orr	w14, w23, w15
	cmp	w13, #0
	ldr	w13, [sp, #52]
	csel	w13, w13, wzr, ne
	cmp	w10, w28
	cset	w15, le
	orr	w23, w14, w13
	and	w8, w15, w8
.LBB19_32:
	cbnz	w23, .LBB19_14
	b	.LBB19_15
.LBB19_33:
	ldur	x30, [x29, #-24]
	mov	w8, #1
.LBB19_34:
	ldr	w12, [sp, #8]
	and	w9, w8, #0x1
	cmp	w12, #2
	b.ne	.LBB19_36
	ldr	x10, [sp, #80]
	strb	w9, [x10, #105]
	b	.LBB19_37
.LBB19_36:
	ldr	x10, [sp, #80]
	strb	w9, [x10, #104]
.LBB19_37:
	ldr	w9, [x30, #1784]
	ldr	w3, [sp, #4]
	cmp	w9, #2
	b.lt	.LBB19_169
	adrp	x9, .L.str.111
	adrp	x10, .L.str.110
	add	x9, x9, :lo12:.L.str.111
	add	x10, x10, :lo12:.L.str.110
	cmp	w12, #2
	adrp	x11, .L.str.109
	add	x11, x11, :lo12:.L.str.109
	csel	x9, x10, x9, eq
	cmp	w12, #3
	adrp	x10, .L.str.113
	adrp	x12, .L.str.112
	add	x10, x10, :lo12:.L.str.113
	add	x12, x12, :lo12:.L.str.112
	csel	x2, x11, x9, eq
	tst	w8, #0x1
	adrp	x1, .L.str.115
	ldr	x0, [x30]
	csel	x4, x12, x10, ne
	add	x1, x1, :lo12:.L.str.115
	bl	_dev_info
	b	.LBB19_169
.LBB19_39:
	ldr	x9, [x22, #120]
	ldr	w8, [x9, #116]
	cbz	w8, .LBB19_83
	ldp	w0, w14, [x22, #188]
	ldr	x10, [x1, #1464]
	ldr	x11, [x1, #1456]
	ldr	x15, [sp, #80]
	cmp	w14, #0
	lsr	w17, w0, #3
	cinc	w12, w14, lt
	ldr	x10, [x10, #8]
	ldr	x11, [x11, #8]
	asr	w3, w12, #1
	ldr	w13, [x15]
	cmp	w2, #2
	ldr	w12, [x15, #12]
	b.ne	.LBB19_85
	mov	w4, wzr
	b	.LBB19_86
.LBB19_42:
	mul	w0, w7, w8
	sbfiz	x0, x0, #2, #32
	add	x10, x10, x0
	add	x11, x11, x0
	mov	w0, w7
	mov	w7, w3
.LBB19_43:
	sub	w16, w14, w17
	cmp	w0, w7
	str	w16, [sp, #76]
	b.ge	.LBB19_77
	cmp	w8, #1
	lsl	w17, w16, #10
	ldrb	w2, [x13, #1]
	csinc	w8, w8, wzr, gt
	ldrb	w5, [x13, #2]
	add	x28, x12, w17, sxtw
	ldrb	w6, [x13, #3]
	mov	w12, #3
	sub	w4, w14, #1
	stur	w8, [x29, #-72]
	lsl	w8, w12, w2
	lsl	w24, w12, w5
	lsl	w25, w12, w6
	mov	w21, #1
	mov	x23, x28
	stur	w7, [x29, #-56]
	stur	w8, [x29, #-40]
	b	.LBB19_46
.LBB19_45:
	ldur	w7, [x29, #-56]
	add	w0, w0, #1
	ldur	x1, [x29, #-24]
	cmp	w0, w7
	b.eq	.LBB19_78
.LBB19_46:
	ldr	w12, [x22, #268]
	mov	w8, w0
	cbz	w12, .LBB19_48
	ldr	w8, [x22, #192]
	mvn	w12, w0
	add	w8, w8, w12
.LBB19_48:
	ldur	w12, [x29, #-48]
	ldr	x1, [sp, #80]
	cmp	w12, #4
	b.lo	.LBB19_45
	ldr	x12, [x22, #120]
	mov	w30, wzr
	ldur	w16, [x29, #-64]
	ldur	w20, [x29, #-72]
	ldr	w12, [x12, #104]
	mul	w8, w8, w16
	ldr	x16, [sp, #32]
	mul	w12, w12, w9
	add	x8, x16, x8
	add	x8, x8, x12
	b	.LBB19_52
.LBB19_50:
	orr	x12, x12, x3, lsr #27
	ldrb	w16, [x23, x16]
	ldrb	w17, [x23, x17]
	ldrb	w3, [x13]
	ldrb	w7, [x28, x7]
	ldrb	w12, [x28, x12]
	lsl	w16, w16, w3
	lsl	w17, w17, w2
	orr	w16, w17, w16
	lsl	w3, w7, w5
	lsl	w12, w12, w6
	orr	w16, w16, w3
	orr	w16, w16, w12
	mov	w12, #4
	lsr	w17, w16, #8
	strb	w16, [x8, #2]
	strb	w17, [x8]
.LBB19_51:
	add	x8, x8, x12
	subs	w20, w20, #1
	add	w30, w30, #4
	b.eq	.LBB19_45
.LBB19_52:
	ldr	w3, [x10]
	ldr	w12, [x11]
	cbz	w15, .LBB19_63
	ldur	x16, [x29, #-24]
	mov	w19, #65535
	ldr	x17, [x16, #888]
	cbz	x17, .LBB19_56
	ldr	w7, [x16, #212]
	asr	w26, w30, #1
	sbfiz	x26, x26, #1, #32
	asr	w7, w7, #1
	mul	w7, w7, w0
	add	x17, x17, w7, sxtw #1
	ldp	w27, w7, [x1, #80]
	ldrh	w16, [x17, x26]
	orr	x26, x26, #0x2
	cmp	w7, #10
	ldrh	w17, [x17, x26]
	csinc	w7, w27, wzr, eq
	ldr	w26, [x1, #92]
	sdiv	w16, w16, w7
	sdiv	w27, w17, w7
	sub	w17, w26, w16
	cmp	w17, w19
	csel	w16, w17, w19, lo
	cmp	w17, #0
	csel	w7, w19, w16, lt
	subs	w26, w26, w27
	b.mi	.LBB19_57
	mov	w19, #65535
	mvn	w16, w17
	cmp	w26, w19
	csel	w19, w26, w19, lo
	lsr	w26, w16, #31
	b	.LBB19_58
.LBB19_56:
	mov	w26, #1
	mov	w7, #65535
	b	.LBB19_58
.LBB19_57:
	mov	w26, wzr
.LBB19_58:
	and	w16, w12, #0xf8f8f8f8
	and	w21, w26, w21
	eor	w17, w16, w3
	cmp	w14, w7
	b.le	.LBB19_60
	ldrb	w16, [x13]
	mov	w27, #3
	ldur	x1, [x29, #-24]
	tst	w17, #0xff
	lsl	w26, w7, #10
	lsl	w16, w27, w16
	ldur	w27, [x29, #-40]
	ldr	x23, [x1, #1520]
	csel	w16, wzr, w16, eq
	tst	w17, #0xff00
	ldr	x1, [sp, #80]
	csel	w27, wzr, w27, eq
	cmp	w4, w7
	add	x23, x23, x26
	cset	w26, le
	orr	w7, w27, w16
	and	w21, w26, w21
	cmp	w14, w19
	b.gt	.LBB19_61
	b	.LBB19_62
.LBB19_60:
	mov	w7, wzr
	cmp	w14, w19
	b.le	.LBB19_62
.LBB19_61:
	ldur	x16, [x29, #-24]
	tst	w17, #0xff0000
	lsr	w17, w17, #24
	csel	w26, wzr, w24, eq
	cmp	w17, #0
	lsl	w17, w19, #10
	ldr	x16, [x16, #1520]
	csel	w27, wzr, w25, eq
	cmp	w4, w19
	add	x28, x16, x17
	orr	w16, w26, w7
	cset	w17, le
	orr	w7, w27, w16
	and	w21, w17, w21
.LBB19_62:
	cbz	w7, .LBB19_68
.LBB19_63:
	lsl	w16, w12, #2
	lsr	x17, x12, #6
	lsr	x7, x12, #14
	and	x16, x16, #0x3e0
	lsr	x12, x12, #22
	and	x17, x17, #0x3e0
	and	x7, x7, #0x3e0
	bfxil	x16, x3, #3, #5
	and	x12, x12, #0x3e0
	bfxil	x17, x3, #11, #5
	bfxil	x7, x3, #19, #5
	cmp	w9, #4
	b.eq	.LBB19_66
	cmp	w9, #2
	b.eq	.LBB19_50
	orr	x12, x12, x3, lsr #27
	ldrb	w16, [x23, x16]
	ldrb	w17, [x23, x17]
	ldrb	w3, [x13]
	ldrb	w7, [x28, x7]
	ldrb	w12, [x28, x12]
	lsl	w16, w16, w3
	lsl	w17, w17, w2
	orr	w16, w17, w16
	lsl	w17, w7, w5
	orr	w16, w16, w17
	lsl	w12, w12, w6
	orr	w16, w16, w12
	mov	w12, #2
	strh	w16, [x8]
	b	.LBB19_51
.LBB19_66:
	orr	x12, x12, x3, lsr #27
	ldrb	w16, [x23, x16]
	ldrb	w17, [x23, x17]
	ldrb	w3, [x13]
	ldrb	w7, [x28, x7]
	ldrb	w12, [x28, x12]
	lsl	w16, w16, w3
	lsl	w17, w17, w2
	orr	w16, w17, w16
	lsl	w17, w7, w5
	orr	w16, w16, w17
	lsl	w12, w12, w6
	orr	w17, w16, w12
	ldur	w12, [x29, #-32]
	cbz	w12, .LBB19_71
	ldr	x12, [x22, #120]
	mov	w7, #255
	ldr	w16, [x8]
	and	w3, w17, #0xff00
	and	w17, w17, #0xff
	ldr	w12, [x12, #100]
	lsl	w12, w7, w12
	bic	w12, w16, w12
	str	w12, [x8]
	ldr	x16, [x22, #120]
	ldr	w16, [x16, #100]
	sub	w16, w16, #8
	lsl	w16, w3, w16
	orr	w12, w16, w12
	str	w12, [x8]
	ldr	x16, [x22, #120]
	ldr	w16, [x16, #96]
	lsl	w16, w7, w16
	bic	w12, w12, w16
	str	w12, [x8]
	ldr	x16, [x22, #120]
	ldr	w16, [x16, #96]
	lsl	w16, w17, w16
	orr	w16, w16, w12
	b	.LBB19_74
.LBB19_68:
	cmp	w9, #4
	b.eq	.LBB19_72
	cmp	w9, #2
	b.ne	.LBB19_75
	ldrb	w12, [x8, #1]
	ldrb	w16, [x8, #3]
	lsl	w17, w12, #8
	mov	w12, #4
	lsl	w16, w16, #8
	strh	w17, [x8]
	strh	w16, [x8, #2]
	b	.LBB19_51
.LBB19_71:
	lsr	w16, w17, #8
	mov	w12, #8
	strb	w17, [x8, #4]
	strb	w16, [x8]
	b	.LBB19_51
.LBB19_72:
	ldur	w12, [x29, #-32]
	cbz	w12, .LBB19_76
	ldr	x12, [x22, #120]
	mov	w3, #255
	ldr	w17, [x8]
	ldp	w12, w16, [x12, #96]
	lsl	w16, w3, w16
	lsl	w12, w3, w12
	orr	w12, w12, w16
	bic	w16, w17, w12
.LBB19_74:
	mov	w12, #4
	str	w16, [x8]
	b	.LBB19_51
.LBB19_75:
	mov	w12, #2
	strh	wzr, [x8]
	b	.LBB19_51
.LBB19_76:
	ldp	w12, w16, [x8]
	and	w17, w12, #0xffffff00
	and	w16, w16, #0xffffff00
	mov	w12, #8
	stp	w17, w16, [x8]
	b	.LBB19_51
.LBB19_77:
	mov	w21, #1
.LBB19_78:
	ldr	w11, [sp, #8]
	and	w8, w21, #0x1
	cmp	w11, #2
	b.ne	.LBB19_80
	ldr	x9, [sp, #80]
	strb	w8, [x9, #105]
	b	.LBB19_81
.LBB19_80:
	ldr	x9, [sp, #80]
	strb	w8, [x9, #104]
.LBB19_81:
	ldr	w8, [x1, #1784]
	cmp	w8, #2
	b.lt	.LBB19_169
	adrp	x8, .L.str.111
	adrp	x9, .L.str.110
	add	x8, x8, :lo12:.L.str.111
	add	x9, x9, :lo12:.L.str.110
	cmp	w11, #2
	adrp	x10, .L.str.109
	add	x10, x10, :lo12:.L.str.109
	csel	x8, x9, x8, eq
	cmp	w11, #3
	adrp	x9, .L.str.113
	adrp	x11, .L.str.112
	add	x9, x9, :lo12:.L.str.113
	add	x11, x11, :lo12:.L.str.112
	csel	x2, x10, x8, eq
	tst	w21, #0x1
	ldr	x0, [x1]
	adrp	x1, .L.str.115
	csel	x4, x11, x9, ne
	add	x1, x1, :lo12:.L.str.115
	ldr	w3, [sp, #76]
	bl	_dev_info
	b	.LBB19_169
.LBB19_83:
	ldp	w11, w8, [x22, #188]
	ldr	x9, [x1, #1464]
	ldr	x10, [x1, #1456]
	cmp	w8, #0
	ldr	x24, [x9, #8]
	cinc	w9, w8, lt
	ldr	x25, [x10, #8]
	lsr	w10, w11, #3
	asr	w12, w9, #1
	cmp	w2, #2
	stur	w10, [x29, #-64]
	b.ne	.LBB19_134
	mov	w28, wzr
	b	.LBB19_135
.LBB19_85:
	mul	w15, w3, w17
	mov	w4, w3
	mov	w3, w14
	sbfiz	x15, x15, #3, #32
	add	x10, x10, x15
	add	x11, x11, x15
.LBB19_86:
	sub	w15, w13, w12
	ldr	x12, [sp, #80]
	cmp	w4, w3
	ldrb	w12, [x12, #77]
	str	w15, [sp, #72]
	b.ge	.LBB19_128
	ldr	x14, [x1, #1520]
	lsl	w15, w15, #10
	ldr	w2, [x1, #1568]
	cmp	w17, #1
	ldr	w16, [x22, #260]
	mov	w5, #255
	ldr	w9, [x9, #120]
	add	x24, x14, w15, sxtw
	mov	w15, #1
	ubfx	w7, w2, #2, #1
	stur	w16, [x29, #-48]
	sub	w16, w13, #1
	stur	w9, [x29, #-72]
	csinc	w9, w17, wzr, gt
	mov	x25, x24
	mov	x26, x24
	mov	x27, x24
	stur	w2, [x29, #-40]
	str	w9, [sp, #76]
	stur	w0, [x29, #-56]
	stur	w3, [x29, #-64]
	b	.LBB19_90
.LBB19_88:
	add	x11, x11, x28
	add	x10, x10, x28
	ldur	x1, [x29, #-24]
	ldur	w0, [x29, #-56]
	ldur	w3, [x29, #-64]
	ldur	w4, [x29, #-32]
.LBB19_89:
	add	w4, w4, #1
	cmp	w4, w3
	b.eq	.LBB19_129
.LBB19_90:
	ldr	w14, [x22, #268]
	mov	w9, w4
	cbz	w14, .LBB19_92
	ldr	w9, [x22, #192]
	mvn	w14, w4
	add	w9, w9, w14
.LBB19_92:
	cmp	w0, #8
	b.lo	.LBB19_89
	ldr	x14, [x22, #120]
	mov	x28, xzr
	ldur	w17, [x29, #-72]
	stur	w4, [x29, #-32]
	ldr	w6, [sp, #76]
	ldr	w14, [x14, #104]
	mul	w9, w9, w17
	ldr	x17, [sp, #32]
	ldr	x1, [sp, #80]
	mul	w14, w14, w8
	add	x9, x17, x9
	add	x30, x9, x14
	b	.LBB19_96
.LBB19_94:
	ldrb	w0, [x27, x0]
	and	x20, x20, #0x3e0
	bfxil	x20, x21, #35, #5
	and	x19, x19, #0x3e0
	ldrb	w17, [x27, x17]
	bfxil	x19, x21, #43, #5
	ldrb	w4, [x26, x4]
	and	x3, x3, #0x3e0
	ldrb	w14, [x26, x14]
	bfxil	x3, x21, #51, #5
	and	x9, x9, #0x3e0
	lsl	w0, w0, #12
	ldrb	w20, [x25, x20]
	bfxil	x9, x21, #59, #5
	orr	w17, w0, w17, lsl #14
	ldrb	w0, [x25, x19]
	orr	w17, w17, w4, lsl #10
	ldrb	w3, [x24, x3]
	orr	w14, w17, w14, lsl #8
	ldrb	w9, [x24, x9]
	orr	w14, w14, w20, lsl #6
	orr	w14, w14, w0, lsl #4
	orr	w14, w14, w3, lsl #2
	orr	w9, w14, w9
	and	w9, w9, w2
	mov	w2, #2
	strh	w9, [x30]
.LBB19_95:
	add	x30, x30, x2
	add	x28, x28, #8
	subs	w6, w6, #1
	b.eq	.LBB19_88
.LBB19_96:
	ldr	x23, [x11, x28]
	ldr	x21, [x10, x28]
	and	x2, x23, #0xf8f8f8f8f8f8f8f8
	cbz	w12, .LBB19_99
	ldur	x14, [x29, #-24]
	ldr	x9, [x14, #888]
	cbz	x9, .LBB19_102
	ldr	w14, [x14, #212]
	asr	w0, w28, #1
	ldur	w17, [x29, #-32]
	sbfiz	x0, x0, #1, #32
	orr	x19, x0, #0x4
	ldr	w20, [x1, #92]
	asr	w14, w14, #1
	mul	w14, w14, w17
	add	x9, x9, w14, sxtw #1
	ldp	w3, w14, [x1, #80]
	ldrh	w4, [x9, x0]
	ldrh	w19, [x9, x19]
	cmp	w14, #10
	csinc	w14, w3, wzr, eq
	sdiv	w3, w4, w14
	orr	x4, x0, #0x2
	orr	x0, x0, #0x6
	ldrh	w4, [x9, x4]
	ldrh	w9, [x9, x0]
	sub	w0, w20, w3
	cmp	w0, #255
	sdiv	w4, w4, w14
	csel	w3, w0, w5, lo
	cmp	w0, #0
	sub	w4, w20, w4
	sdiv	w19, w19, w14
	sdiv	w17, w9, w14
	csel	w14, w5, w3, lt
	cmp	w4, #255
	sub	w3, w20, w19
	csel	w9, w4, w5, lo
	cmp	w4, #0
	csel	w9, w5, w9, lt
	cmp	w3, #255
	csel	w19, w3, w5, lo
	cmp	w3, #0
	sub	w17, w20, w17
	csel	w20, w5, w19, lt
	orr	w3, w17, w3
	cmp	w17, #255
	orr	w3, w3, w4
	csel	w4, w17, w5, lo
	orr	w0, w3, w0
	cmp	w17, #0
	mvn	w17, w0
	csel	w3, w5, w4, lt
	lsr	w0, w17, #31
	b	.LBB19_103
.LBB19_99:
	ldur	w9, [x29, #-40]
	tbnz	w9, #2, .LBB19_121
	eor	x9, x2, x21
	cbz	x9, .LBB19_118
	tst	w9, #0xff
	mov	w14, #49152
	csel	w14, wzr, w14, eq
	tst	x9, #0xff00
	orr	w17, w14, #0x3000
	csel	w14, w14, w17, eq
	tst	x9, #0xff0000
	orr	w17, w14, #0xc00
	csel	w14, w14, w17, eq
	tst	x9, #0xff000000
	orr	w17, w14, #0x300
	csel	w14, w14, w17, eq
	tst	x9, #0xff00000000
	orr	w17, w14, #0xc0
	csel	w14, w14, w17, eq
	tst	x9, #0xff0000000000
	orr	w17, w14, #0x30
	csel	w14, w14, w17, eq
	tst	x9, #0xff000000000000
	orr	w17, w14, #0xc
	lsr	x9, x9, #56
	csel	w2, w14, w17, eq
	cbz	x9, .LBB19_114
	b	.LBB19_111
.LBB19_102:
	mov	w0, #1
	mov	w14, #255
	mov	w9, #255
	mov	w20, #255
	mov	w3, #255
.LBB19_103:
	eor	x19, x2, x21
	and	w15, w0, w15
	cmp	w13, w14
	b.le	.LBB19_105
	tst	w19, #0xff
	ldur	x1, [x29, #-24]
	cset	w17, ne
	orr	w17, w17, w7
	cmp	w17, #0
	mov	w17, #49152
	csel	w17, w17, wzr, ne
	tst	x19, #0xff00
	cset	w0, ne
	ldr	x4, [x1, #1520]
	orr	w0, w0, w7
	orr	w2, w17, #0x3000
	cmp	w0, #0
	ldr	x1, [sp, #80]
	csel	w2, w2, w17, ne
	cmp	w16, w14
	lsl	w14, w14, #10
	cset	w17, le
	add	x27, x4, x14
	and	w15, w17, w15
	cmp	w13, w9
	b.gt	.LBB19_106
	b	.LBB19_107
.LBB19_105:
	mov	w2, wzr
	cmp	w13, w9
	b.le	.LBB19_107
.LBB19_106:
	tst	x19, #0xff0000
	orr	w17, w2, #0xc00
	cset	w14, ne
	ldur	x0, [x29, #-24]
	orr	w14, w14, w7
	cmp	w14, #0
	csel	w14, w17, w2, ne
	tst	x19, #0xff000000
	cset	w17, ne
	ldr	x0, [x0, #1520]
	orr	w17, w17, w7
	orr	w2, w14, #0x300
	cmp	w17, #0
	csel	w2, w2, w14, ne
	cmp	w16, w9
	lsl	w9, w9, #10
	cset	w14, le
	add	x26, x0, x9
	and	w15, w14, w15
.LBB19_107:
	cmp	w13, w20
	b.le	.LBB19_109
	tst	x19, #0xff00000000
	orr	w14, w2, #0xc0
	cset	w9, ne
	ldur	x17, [x29, #-24]
	orr	w9, w9, w7
	cmp	w9, #0
	csel	w9, w14, w2, ne
	tst	x19, #0xff0000000000
	cset	w14, ne
	ldr	x17, [x17, #1520]
	orr	w14, w14, w7
	orr	w0, w9, #0x30
	cmp	w14, #0
	csel	w2, w0, w9, ne
	cmp	w16, w20
	lsl	w9, w20, #10
	cset	w14, le
	add	x25, x17, x9
	and	w15, w14, w15
	cmp	w13, w3
	b.le	.LBB19_114
	b	.LBB19_110
.LBB19_109:
	cmp	w13, w3
	b.le	.LBB19_114
.LBB19_110:
	tst	x19, #0xff000000000000
	ldur	x14, [x29, #-24]
	cset	w9, ne
	lsr	x0, x19, #56
	orr	w9, w9, w7
	lsl	w17, w3, #10
	cmp	w9, #0
	orr	w9, w2, #0xc
	ldr	x14, [x14, #1520]
	csel	w2, w9, w2, ne
	cmp	x0, #0
	cset	w9, ne
	cmp	w16, w3
	cset	w0, le
	orr	w9, w9, w7
	add	x24, x14, x17
	and	w15, w0, w15
	tbz	w9, #0, .LBB19_114
.LBB19_111:
	orr	w2, w2, #0x3
	cmp	w8, #4
	b.ne	.LBB19_116
.LBB19_112:
	lsr	x14, x23, #6
	lsl	w9, w23, #2
	and	x14, x14, #0x3e0
	lsr	x17, x23, #14
	and	x9, x9, #0x3e0
	bfxil	x14, x21, #11, #5
	bfxil	x9, x21, #3, #5
	and	x17, x17, #0x3e0
	lsr	x0, x23, #22
	bfxil	x17, x21, #19, #5
	and	x0, x0, #0x3e0
	lsr	x3, x23, #30
	ldrb	w14, [x27, x14]
	bfxil	x0, x21, #27, #5
	and	x3, x3, #0x3e0
	lsr	x4, x23, #38
	ldrb	w9, [x27, x9]
	bfxil	x3, x21, #35, #5
	and	x4, x4, #0x3e0
	lsr	x19, x23, #46
	ldrb	w17, [x26, x17]
	bfxil	x4, x21, #43, #5
	and	x19, x19, #0x3e0
	lsr	x20, x23, #54
	bfxil	x19, x21, #51, #5
	and	x20, x20, #0x3e0
	ldrb	w0, [x26, x0]
	bfxil	x20, x21, #59, #5
	lsl	w14, w14, #12
	ldrb	w3, [x25, x3]
	orr	w9, w14, w9, lsl #14
	ldrb	w14, [x25, x4]
	orr	w9, w9, w17, lsl #10
	ldrb	w17, [x24, x19]
	orr	w9, w9, w0, lsl #8
	ldrb	w0, [x24, x20]
	orr	w9, w9, w3, lsl #6
	orr	w9, w9, w14, lsl #4
	ldur	w14, [x29, #-48]
	orr	w9, w9, w17, lsl #2
	orr	w9, w9, w0
	and	w9, w9, w2
	cbz	w14, .LBB19_122
	ldr	x14, [x22, #120]
	and	w0, w9, #0xff00
	ldr	w17, [x30]
	and	w9, w9, #0xff
	ldr	w14, [x14, #100]
	lsl	w14, w5, w14
	bic	w14, w17, w14
	str	w14, [x30]
	ldr	x17, [x22, #120]
	ldr	w17, [x17, #100]
	sub	w17, w17, #8
	lsl	w17, w0, w17
	orr	w14, w17, w14
	str	w14, [x30]
	ldr	x17, [x22, #120]
	ldr	w17, [x17, #96]
	lsl	w17, w5, w17
	bic	w14, w14, w17
	str	w14, [x30]
	ldr	x17, [x22, #120]
	ldr	w17, [x17, #96]
	lsl	w9, w9, w17
	orr	w9, w9, w14
	b	.LBB19_125
.LBB19_114:
	cbz	w2, .LBB19_118
	cmp	w8, #4
	b.eq	.LBB19_112
.LBB19_116:
	lsr	x0, x23, #6
	lsr	x4, x23, #14
	lsr	x14, x23, #22
	lsl	w17, w23, #2
	and	x0, x0, #0x3e0
	and	x17, x17, #0x3e0
	and	x4, x4, #0x3e0
	and	x14, x14, #0x3e0
	lsr	x20, x23, #30
	lsr	x19, x23, #38
	lsr	x3, x23, #46
	lsr	x9, x23, #54
	bfxil	x0, x21, #11, #5
	bfxil	x4, x21, #19, #5
	bfxil	x17, x21, #3, #5
	bfxil	x14, x21, #27, #5
	cmp	w8, #2
	b.ne	.LBB19_94
	ldrb	w0, [x27, x0]
	and	x20, x20, #0x3e0
	bfxil	x20, x21, #35, #5
	and	x19, x19, #0x3e0
	ldrb	w17, [x27, x17]
	bfxil	x19, x21, #43, #5
	ldrb	w4, [x26, x4]
	and	x3, x3, #0x3e0
	ldrb	w14, [x26, x14]
	bfxil	x3, x21, #51, #5
	and	x9, x9, #0x3e0
	lsl	w0, w0, #12
	ldrb	w20, [x25, x20]
	bfxil	x9, x21, #59, #5
	orr	w17, w0, w17, lsl #14
	ldrb	w0, [x25, x19]
	orr	w17, w17, w4, lsl #10
	ldrb	w3, [x24, x3]
	orr	w14, w17, w14, lsl #8
	ldrb	w9, [x24, x9]
	orr	w14, w14, w20, lsl #6
	orr	w14, w14, w0, lsl #4
	orr	w14, w14, w3, lsl #2
	orr	w9, w14, w9
	and	w9, w9, w2
	mov	w2, #4
	lsr	w14, w9, #8
	strb	w9, [x30, #2]
	strb	w14, [x30]
	b	.LBB19_95
.LBB19_118:
	cmp	w8, #4
	b.eq	.LBB19_123
	cmp	w8, #2
	b.ne	.LBB19_126
	ldrb	w9, [x30, #1]
	mov	w2, #4
	ldrb	w14, [x30, #3]
	lsl	w9, w9, #8
	lsl	w14, w14, #8
	strh	w9, [x30]
	strh	w14, [x30, #2]
	b	.LBB19_95
.LBB19_121:
	mov	w2, #65535
	cmp	w8, #4
	b.ne	.LBB19_116
	b	.LBB19_112
.LBB19_122:
	lsr	w14, w9, #8
	mov	w2, #8
	strb	w9, [x30, #4]
	strb	w14, [x30]
	b	.LBB19_95
.LBB19_123:
	ldur	w9, [x29, #-48]
	cbz	w9, .LBB19_127
	ldr	x9, [x22, #120]
	ldr	w17, [x30]
	ldp	w9, w14, [x9, #96]
	lsl	w14, w5, w14
	lsl	w9, w5, w9
	orr	w9, w9, w14
	bic	w9, w17, w9
.LBB19_125:
	mov	w2, #4
	str	w9, [x30]
	b	.LBB19_95
.LBB19_126:
	mov	w2, #2
	strh	wzr, [x30]
	b	.LBB19_95
.LBB19_127:
	ldp	w9, w14, [x30]
	mov	w2, #8
	and	w9, w9, #0xffffff00
	and	w14, w14, #0xffffff00
	stp	w9, w14, [x30]
	b	.LBB19_95
.LBB19_128:
	mov	w15, #1
.LBB19_129:
	ldr	w11, [sp, #8]
	and	w8, w15, #0x1
	cmp	w11, #2
	b.ne	.LBB19_131
	ldr	x9, [sp, #80]
	strb	w8, [x9, #105]
	b	.LBB19_132
.LBB19_131:
	ldr	x9, [sp, #80]
	strb	w8, [x9, #104]
.LBB19_132:
	ldr	w8, [x1, #1784]
	cmp	w8, #2
	b.lt	.LBB19_169
	adrp	x8, .L.str.111
	adrp	x9, .L.str.110
	add	x8, x8, :lo12:.L.str.111
	add	x9, x9, :lo12:.L.str.110
	cmp	w11, #2
	adrp	x10, .L.str.109
	add	x10, x10, :lo12:.L.str.109
	csel	x8, x9, x8, eq
	cmp	w11, #3
	adrp	x9, .L.str.112
	adrp	x11, .L.str.113
	add	x9, x9, :lo12:.L.str.112
	add	x11, x11, :lo12:.L.str.113
	csel	x2, x10, x8, eq
	cmp	w12, #0
	ldr	x0, [x1]
	ldr	w3, [sp, #72]
	csel	x4, x11, x9, eq
	tst	w15, #0x1
	adrp	x1, .L.str.116
	csel	x5, x9, x11, ne
	add	x1, x1, :lo12:.L.str.116
	b	.LBB19_171
.LBB19_134:
	mul	w9, w12, w10
	mov	w28, w12
	mov	w12, w8
	sbfiz	x9, x9, #3, #32
	add	x24, x24, x9
	add	x25, x25, x9
.LBB19_135:
	ldr	x9, [sp, #80]
	lsr	w23, w11, #2
	ldr	x10, [x1, #1520]
	stur	w11, [x29, #-40]
	ldr	w20, [x9]
	ldr	w19, [x9, #12]
	stur	x10, [x29, #-72]
	ldrb	w26, [x9, #77]
	ldr	w9, [x22, #268]
	ldr	w10, [x1, #1568]
	stur	w10, [x29, #-32]
	cbz	w9, .LBB19_137
	sub	w8, w8, w12
	sub	w9, w12, w28
	ldr	x21, [sp, #32]
	mov	w1, wzr
	mul	w8, w8, w23
	mov	w27, w12
	mul	w9, w9, w23
	add	x0, x21, x8
	sxtw	x2, w9
	bl	memset
	ldr	w8, [x22, #192]
	mvn	w9, w28
	add	w8, w8, w9
	mul	w8, w8, w23
	neg	w23, w23
	add	x21, x21, x8
	b	.LBB19_138
.LBB19_137:
	sub	w8, w12, w28
	mul	w9, w28, w23
	ldr	x10, [sp, #32]
	mov	w1, wzr
	mul	w8, w8, w23
	mov	w27, w12
	add	x21, x10, w9, sxtw
	sxtw	x2, w8
	mov	x0, x21
	bl	memset
.LBB19_138:
	sub	w8, w20, w19
	ldr	x1, [sp, #80]
	cmp	w27, w28
	str	w8, [sp, #76]
	b.le	.LBB19_164
	ldur	w11, [x29, #-64]
	lsl	w8, w8, #10
	ldur	x13, [x29, #-72]
	mov	w12, w27
	ldur	w9, [x29, #-32]
	sub	w10, w20, #1
	cmp	w11, #1
	sxtw	x2, w23
	add	x15, x13, w8, sxtw
	csinc	w11, w11, wzr, gt
	ubfx	w9, w9, #2, #1
	mov	w8, #1
	mov	w13, #255
	lsl	x14, x11, #3
	mov	x16, x15
	mov	x17, x15
	mov	x0, x15
	ldur	x27, [x29, #-24]
	ldur	w11, [x29, #-40]
	stur	w12, [x29, #-48]
	stur	x2, [x29, #-56]
	b	.LBB19_142
.LBB19_140:
	add	x25, x25, x1
	add	x24, x24, x1
	ldr	x1, [sp, #80]
	ldur	w11, [x29, #-40]
	ldur	w12, [x29, #-48]
	ldur	x2, [x29, #-56]
.LBB19_141:
	add	w28, w28, #1
	add	x21, x21, x2
	cmp	w28, w12
	b.eq	.LBB19_165
.LBB19_142:
	cmp	w11, #8
	b.lo	.LBB19_141
	mov	x1, xzr
	mov	x2, x21
	b	.LBB19_147
.LBB19_144:
	orr	w6, w6, #0xc000
.LBB19_145:
	lsl	w11, w5, #2
	lsr	x12, x5, #6
	and	x11, x11, #0x3e0
	and	x12, x12, #0x3e0
	lsr	x3, x5, #14
	bfxil	x11, x4, #3, #5
	and	x3, x3, #0x3e0
	bfxil	x12, x4, #11, #5
	lsr	x7, x5, #22
	bfxil	x3, x4, #19, #5
	and	x7, x7, #0x3e0
	lsr	x19, x5, #30
	bfxil	x7, x4, #27, #5
	and	x19, x19, #0x3e0
	lsr	x22, x5, #38
	ldrb	w11, [x0, x11]
	ldrb	w12, [x0, x12]
	bfxil	x19, x4, #35, #5
	and	x22, x22, #0x3e0
	lsr	x23, x5, #46
	ldrb	w3, [x17, x3]
	bfxil	x22, x4, #43, #5
	and	x23, x23, #0x3e0
	lsr	x5, x5, #54
	ldrb	w7, [x17, x7]
	bfxil	x23, x4, #51, #5
	and	x5, x5, #0x3e0
	orr	w11, w11, w12, lsl #2
	bfxil	x5, x4, #59, #5
	ldrb	w4, [x16, x19]
	ldrb	w12, [x16, x22]
	orr	w11, w11, w3, lsl #4
	ldrb	w3, [x15, x23]
	orr	w11, w11, w7, lsl #6
	ldrb	w5, [x15, x5]
	orr	w11, w11, w4, lsl #8
	orr	w11, w11, w12, lsl #10
	orr	w11, w11, w3, lsl #12
	orr	w11, w11, w5, lsl #14
	and	w11, w11, w6
	strh	w11, [x2]
.LBB19_146:
	add	x1, x1, #8
	add	x2, x2, #2
	cmp	x14, x1
	b.eq	.LBB19_140
.LBB19_147:
	ldr	x5, [x25, x1]
	ldr	x4, [x24, x1]
	and	x6, x5, #0xf8f8f8f8f8f8f8f8
	cbz	w26, .LBB19_150
	ldr	x11, [x27, #888]
	cbz	x11, .LBB19_153
	ldr	w7, [x27, #212]
	asr	w19, w1, #1
	ldr	x12, [sp, #80]
	sbfiz	x19, x19, #1, #32
	orr	x30, x19, #0x4
	asr	w7, w7, #1
	mul	w7, w7, w28
	add	x11, x11, w7, sxtw #1
	ldp	w22, w7, [x12, #80]
	ldrh	w23, [x11, x19]
	ldrh	w30, [x11, x30]
	ldr	w12, [x12, #92]
	cmp	w7, #10
	csinc	w7, w22, wzr, eq
	sdiv	w22, w23, w7
	orr	x23, x19, #0x2
	orr	x19, x19, #0x6
	ldrh	w23, [x11, x23]
	ldrh	w11, [x11, x19]
	sub	w19, w12, w22
	cmp	w19, #255
	sdiv	w23, w23, w7
	csel	w22, w19, w13, lo
	cmp	w19, #0
	sub	w27, w12, w23
	sdiv	w3, w30, w7
	csel	w30, w13, w22, lt
	cmp	w27, #255
	sub	w3, w12, w3
	sdiv	w11, w11, w7
	csel	w7, w27, w13, lo
	cmp	w27, #0
	csel	w23, w13, w7, lt
	cmp	w3, #255
	csel	w7, w3, w13, lo
	cmp	w3, #0
	csel	w22, w13, w7, lt
	sub	w11, w12, w11
	orr	w12, w11, w3
	cmp	w11, #255
	orr	w12, w12, w27
	csel	w3, w11, w13, lo
	orr	w12, w12, w19
	cmp	w11, #0
	mvn	w11, w12
	csel	w7, w13, w3, lt
	lsr	w11, w11, #31
	b	.LBB19_154
.LBB19_150:
	ldur	w11, [x29, #-32]
	tbnz	w11, #2, .LBB19_163
	eor	x6, x6, x4
	cbz	x6, .LBB19_146
	tst	w6, #0xff
	mov	w11, #3
	csel	w11, wzr, w11, eq
	tst	x6, #0xff00
	orr	w12, w11, #0xc
	lsr	x3, x6, #56
	csel	w11, w11, w12, eq
	tst	x6, #0xff0000
	orr	w12, w11, #0x30
	csel	w11, w11, w12, eq
	tst	x6, #0xff000000
	orr	w12, w11, #0xc0
	csel	w11, w11, w12, eq
	tst	x6, #0xff00000000
	orr	w12, w11, #0x300
	csel	w11, w11, w12, eq
	tst	x6, #0xff0000000000
	orr	w12, w11, #0xc00
	csel	w11, w11, w12, eq
	tst	x6, #0xff000000000000
	orr	w12, w11, #0x3000
	csel	w6, w11, w12, eq
	cbnz	x3, .LBB19_144
	b	.LBB19_162
.LBB19_153:
	mov	w11, #1
	mov	w30, #255
	mov	w23, #255
	mov	w22, #255
	mov	w7, #255
.LBB19_154:
	eor	x19, x6, x4
	and	w8, w11, w8
	cmp	w20, w30
	b.le	.LBB19_157
	tst	w19, #0xff
	ldur	x0, [x29, #-24]
	cset	w11, ne
	orr	w11, w11, w9
	cmp	w11, #0
	mov	w11, #3
	csel	w11, w11, wzr, ne
	tst	x19, #0xff00
	cset	w12, ne
	ldr	x0, [x0, #1520]
	orr	w12, w12, w9
	orr	w3, w11, #0xc
	cmp	w12, #0
	csel	w6, w3, w11, ne
	cmp	w10, w30
	lsl	w11, w30, #10
	cset	w12, le
	add	x0, x0, x11
	and	w8, w12, w8
	cmp	w20, w23
	b.gt	.LBB19_158
.LBB19_156:
	ldur	x27, [x29, #-24]
	cmp	w20, w22
	b.gt	.LBB19_159
	b	.LBB19_160
.LBB19_157:
	mov	w6, wzr
	cmp	w20, w23
	b.le	.LBB19_156
.LBB19_158:
	tst	x19, #0xff0000
	orr	w12, w6, #0x30
	cset	w11, ne
	ldur	x27, [x29, #-24]
	orr	w11, w11, w9
	cmp	w11, #0
	csel	w11, w12, w6, ne
	tst	x19, #0xff000000
	cset	w12, ne
	ldr	x17, [x27, #1520]
	orr	w12, w12, w9
	orr	w3, w11, #0xc0
	cmp	w12, #0
	csel	w6, w3, w11, ne
	cmp	w10, w23
	lsl	w11, w23, #10
	cset	w12, le
	add	x17, x17, x11
	and	w8, w12, w8
	cmp	w20, w22
	b.le	.LBB19_160
.LBB19_159:
	tst	x19, #0xff00000000
	orr	w12, w6, #0x300
	cset	w11, ne
	ldr	x16, [x27, #1520]
	orr	w11, w11, w9
	cmp	w11, #0
	csel	w11, w12, w6, ne
	tst	x19, #0xff0000000000
	cset	w12, ne
	orr	w3, w11, #0xc00
	orr	w12, w12, w9
	cmp	w12, #0
	csel	w6, w3, w11, ne
	cmp	w10, w22
	lsl	w11, w22, #10
	cset	w12, le
	add	x16, x16, x11
	and	w8, w12, w8
.LBB19_160:
	cmp	w20, w7
	b.le	.LBB19_162
	tst	x19, #0xff000000000000
	lsr	x3, x19, #56
	cset	w11, ne
	ldr	x12, [x27, #1520]
	orr	w11, w11, w9
	lsl	w15, w7, #10
	cmp	w11, #0
	orr	w11, w6, #0x3000
	csel	w6, w11, w6, ne
	cmp	x3, #0
	cset	w11, ne
	cmp	w10, w7
	cset	w3, le
	orr	w11, w11, w9
	add	x15, x12, x15
	and	w8, w3, w8
	tbnz	w11, #0, .LBB19_144
.LBB19_162:
	cbnz	w6, .LBB19_145
	b	.LBB19_146
.LBB19_163:
	mov	w6, #65535
	b	.LBB19_145
.LBB19_164:
	ldur	x27, [x29, #-24]
	mov	w8, #1
.LBB19_165:
	ldr	w12, [sp, #8]
	and	w9, w8, #0x1
	cmp	w12, #2
	b.ne	.LBB19_167
	strb	w9, [x1, #105]
	b	.LBB19_168
.LBB19_167:
	strb	w9, [x1, #104]
.LBB19_168:
	ldr	w9, [x27, #1784]
	cmp	w9, #2
	b.ge	.LBB19_170
.LBB19_169:
	ldp	x20, x19, [sp, #240]
	ldp	x22, x21, [sp, #224]
	ldp	x24, x23, [sp, #208]
	ldp	x26, x25, [sp, #192]
	ldp	x28, x27, [sp, #176]
	ldp	x29, x30, [sp, #160]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #256
	ret
.LBB19_170:
	adrp	x9, .L.str.111
	adrp	x10, .L.str.110
	add	x9, x9, :lo12:.L.str.111
	add	x10, x10, :lo12:.L.str.110
	cmp	w12, #2
	adrp	x11, .L.str.109
	add	x11, x11, :lo12:.L.str.109
	csel	x9, x10, x9, eq
	cmp	w12, #3
	adrp	x10, .L.str.112
	adrp	x12, .L.str.113
	add	x10, x10, :lo12:.L.str.112
	add	x12, x12, :lo12:.L.str.113
	csel	x2, x11, x9, eq
	cmp	w26, #0
	adrp	x1, .L.str.116
	csel	x4, x12, x10, eq
	tst	w8, #0x1
	ldr	x0, [x27]
	csel	x5, x10, x12, ne
	add	x1, x1, :lo12:.L.str.116
	ldr	w3, [sp, #76]
.LBB19_171:
	bl	_dev_info
	b	.LBB19_169
.Lfunc_end19:
	.size	get_full_or_part_data, .Lfunc_end19-get_full_or_part_data

	.p2align	2
	.type	ebc_power_on,@function
ebc_power_on:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	adrp	x8, global_ebc
	str	x21, [sp, #16]
	stp	x20, x19, [sp, #32]
	mov	x29, sp
	ldr	x21, [x8, :lo12:global_ebc]
	add	x0, x21, #320
	bl	cancel_delayed_work_sync
	ldr	w8, [x21, #1868]
	cmp	w8, #1
	b.eq	.LBB20_9
	ldr	w8, [x21, #2084]
	cbz	w8, .LBB20_3
	mov	w0, #1
	bl	ebc_notify
.LBB20_3:
	ldr	w8, [x21, #2072]
	cbnz	w8, .LBB20_5
	mov	w8, #1
	add	x0, x21, #1880
	str	w8, [x21, #2072]
	bl	__pm_stay_awake
.LBB20_5:
	mov	w8, #1
	ldr	x0, [x21, #16]
	add	x19, x21, #112
	str	w8, [x21, #1868]
	cbz	x0, .LBB20_10
	ldr	x8, [x0, #32]
	mov	w1, #1
	blr	x8
	mov	w20, wzr
	ldrb	w8, [x21, #296]
	cbz	w8, .LBB20_8
.LBB20_7:
	mov	w0, #50
	bl	msleep
.LBB20_8:
	ldr	x0, [x21, #8]
	mov	x1, x19
	ldr	x8, [x0, #168]
	blr	x8
	ldr	w8, [x21, #2088]
	mov	w9, #34888
	mov	w10, #1
	cmp	w8, #1
	strb	w10, [x21, x9]
	b.ge	.LBB20_11
.LBB20_9:
	ldp	x20, x19, [sp, #32]
	ldr	x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.LBB20_10:
	ldr	x0, [x21, #24]
	bl	regulator_enable
	mov	w20, w0
	ldrb	w8, [x21, #296]
	cbnz	w8, .LBB20_7
	b	.LBB20_8
.LBB20_11:
	adrp	x1, .L.str.130
	adrp	x2, .L.str.131
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.130
	add	x2, x2, :lo12:.L.str.131
	mov	w3, w20
	bl	_dev_info
	b	.LBB20_9
.Lfunc_end20:
	.size	ebc_power_on, .Lfunc_end20-ebc_power_on

	.p2align	2
	.type	ebc_dump_debug_buffers,@function
ebc_dump_debug_buffers:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-64]!
	stp	x28, x23, [sp, #16]
	mov	x29, sp
	stp	x22, x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	sub	sp, sp, #1040
	mrs	x8, SP_EL0
	adrp	x9, global_ebc
	ldr	x8, [x8, #1584]
	mov	w21, w1
	mov	x19, x0
	mov	w1, wzr
	mov	w2, #1024
	stur	x8, [x29, #-8]
	mov	w8, #34608
	add	x23, x0, x8
	ldr	w20, [x0, #216]
	add	x0, sp, #8
	ldr	x22, [x9, :lo12:global_ebc]
	bl	memset
	mov	w9, #34706
	mov	w10, #34707
	mov	w8, wzr
	mov	w11, #34708
	ldrb	w9, [x19, x9]
	ldrb	w10, [x19, x10]
	orr	w9, w10, w9
	tst	w9, #0xff
	strb	w9, [x19, x11]
	b.ne	.LBB21_3
	ldrb	w8, [x19, #1774]
	cbz	w8, .LBB21_33
.LBB21_2:
	mov	w8, wzr
.LBB21_3:
	cbz	w21, .LBB21_31
	tbnz	w8, #0, .LBB21_31
	ldr	w8, [x23, #104]
	and	w9, w21, w8
	tbz	w9, #0, .LBB21_8
	ldr	x9, [x19, #1456]
	ldr	x9, [x9, #8]
	cbz	x9, .LBB21_8
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.148
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.148
	mov	w1, #1024
	bl	snprintf
	ldr	x8, [x19, #1456]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	ldr	x1, [x8, #8]
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_8:
	and	w9, w21, w8
	tbz	w9, #1, .LBB21_11
	ldr	x9, [x19, #1464]
	ldr	x9, [x9, #8]
	cbz	x9, .LBB21_11
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.149
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.149
	mov	w1, #1024
	bl	snprintf
	ldr	x8, [x19, #1464]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	ldr	x1, [x8, #8]
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_11:
	and	w9, w21, w8
	tbz	w9, #2, .LBB21_14
	ldr	x9, [x19, #1032]
	cbz	x9, .LBB21_14
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.150
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.150
	mov	w1, #1024
	bl	snprintf
	ldr	x1, [x19, #1032]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_14:
	and	w9, w21, w8
	tbz	w9, #3, .LBB21_17
	ldr	x9, [x19, #960]
	cbz	x9, .LBB21_17
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.151
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.151
	mov	w1, #1024
	bl	snprintf
	ldr	x1, [x19, #960]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_17:
	and	w9, w21, w8
	tbz	w9, #4, .LBB21_20
	ldr	x9, [x19, #1176]
	cbz	x9, .LBB21_20
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.152
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.152
	mov	w1, #1024
	bl	snprintf
	ldr	x1, [x19, #1176]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_20:
	and	w9, w21, w8
	tbz	w9, #5, .LBB21_23
	ldr	x9, [x19, #1104]
	cbz	x9, .LBB21_23
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.153
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.153
	mov	w1, #1024
	bl	snprintf
	ldr	x1, [x19, #1104]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_23:
	and	w9, w21, w8
	tbz	w9, #6, .LBB21_26
	ldr	x9, [x19, #1248]
	cbz	x9, .LBB21_26
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.154
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.154
	mov	w1, #1024
	bl	snprintf
	ldr	x1, [x19, #1248]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_26:
	and	w9, w21, w8
	tbz	w9, #7, .LBB21_28
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.155
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.155
	mov	w1, #1024
	bl	snprintf
	ldrsw	x8, [x22, #184]
	add	x0, sp, #8
	ldrsw	x2, [x19, #204]
	mov	w3, w20
	add	x8, x19, x8, lsl #3
	ldr	x1, [x8, #1536]
	bl	write_buffer_to_file
	ldr	w8, [x23, #104]
.LBB21_28:
	and	w8, w21, w8
	tbz	w8, #8, .LBB21_31
	ldr	x8, [x19, #1472]
	ldr	x8, [x8, #8]
	cbz	x8, .LBB21_31
	ldp	w3, w4, [x22, #188]
	adrp	x2, .L.str.156
	add	x0, sp, #8
	add	x2, x2, :lo12:.L.str.156
	mov	w1, #1024
	bl	snprintf
	ldr	x8, [x19, #1472]
	add	x0, sp, #8
	ldrsw	x2, [x19, #200]
	mov	w3, w20
	ldr	x1, [x8, #8]
	bl	write_buffer_to_file
.LBB21_31:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB21_39
	add	sp, sp, #1040
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x28, x23, [sp, #16]
	ldp	x29, x30, [sp], #64
	ldr	x30, [x18, #-8]!
	ret
.LBB21_33:
	ldrb	w8, [x23, #65]
	cbz	w8, .LBB21_36
	ldrb	w8, [x23, #92]
	cbz	w8, .LBB21_3
	ldrb	w8, [x23, #93]
	cbnz	w8, .LBB21_37
	b	.LBB21_3
.LBB21_36:
	ldr	w8, [x23]
	cmp	w8, #0
	b.gt	.LBB21_2
.LBB21_37:
	mov	w8, wzr
	mov	w9, #257
	mov	w10, #1
	ldrb	w11, [x19, #1772]
	str	wzr, [x23]
	strh	w9, [x23, #92]
	strb	w10, [x23, #94]
	cbnz	w11, .LBB21_3
	ldrb	w8, [x19, #1773]
	cmp	w8, #0
	cset	w8, eq
	b	.LBB21_3
.LBB21_39:
	bl	__stack_chk_fail
.Lfunc_end21:
	.size	ebc_dump_debug_buffers, .Lfunc_end21-ebc_dump_debug_buffers

	.p2align	2
	.type	get_ebc_mode_and_fix_buf_mode,@function
get_ebc_mode_and_fix_buf_mode:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	adrp	x8, global_ebc
	str	x19, [sp, #16]
	mov	x19, x2
	mov	x29, sp
	ldr	x8, [x8, :lo12:global_ebc]
	ldr	w8, [x8, #264]
	cmp	w8, #230
	b.ne	.LBB22_3
	mov	w8, #2
	mov	w0, #4
.LBB22_2:
	str	w8, [x19]
	b	.LBB22_24
.LBB22_3:
	tst	w5, #0xff
	b.ne	.LBB22_6
	tbz	w6, #0, .LBB22_6
	mov	w8, #34716
	ldrb	w8, [x0, x8]
	cbz	w8, .LBB22_10
.LBB22_6:
	mov	w9, #1
.LBB22_7:
	ldr	w8, [x19]
	cmp	w8, #23
	b.hi	.LBB22_11
	adrp	x11, .LJTI22_0
	mov	w10, #14
	add	x11, x11, :lo12:.LJTI22_0
	adr	x12, .LBB22_9
	ldrb	w13, [x11, x8]
	add	x12, x12, x13, lsl #2
	br	x12
.LBB22_9:
	orr	w0, w9, #0x4
	b	.LBB22_24
.LBB22_10:
	mov	w9, wzr
	b	.LBB22_7
.LBB22_11:
	ldr	w9, [x0, #1784]
	tbz	w9, #31, .LBB22_26
.LBB22_12:
	mov	w0, #4
	str	w0, [x19]
	b	.LBB22_24
.LBB22_13:
	sub	w8, w1, #12
	cmp	w8, #4
	b.hi	.LBB22_15
	mov	w10, #23
	lsr	w10, w10, w8
	tbnz	w10, #0, .LBB22_17
.LBB22_15:
	tst	w3, #0xff
	b.eq	.LBB22_23
	tst	w4, #0xff
	b.eq	.LBB22_22
	b	.LBB22_23
.LBB22_17:
	adrp	x10, .Lswitch.table.get_ebc_mode_and_fix_buf_mode
	add	x10, x10, :lo12:.Lswitch.table.get_ebc_mode_and_fix_buf_mode
	ldr	w10, [x10, w8, sxtw #2]
.LBB22_18:
	mov	w8, w10
	str	w10, [x19]
.LBB22_19:
	tst	w3, #0xff
	b.eq	.LBB22_23
	tst	w4, #0xff
	b.ne	.LBB22_23
	cmp	w8, #16
	b.ne	.LBB22_25
.LBB22_22:
	mov	w0, #9
	b	.LBB22_24
.LBB22_23:
	orr	w0, w9, #0x2
.LBB22_24:
	ldr	x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.LBB22_25:
	mov	w8, #14
	mov	w0, #9
	b	.LBB22_2
.LBB22_26:
	adrp	x1, .L.str.162
	adrp	x2, .L.str.118
	ldr	x0, [x0]
	add	x1, x1, :lo12:.L.str.162
	add	x2, x2, :lo12:.L.str.118
	mov	w3, w8
	bl	_dev_info
	b	.LBB22_12
.Lfunc_end22:
	.size	get_ebc_mode_and_fix_buf_mode, .Lfunc_end22-get_ebc_mode_and_fix_buf_mode
	.section	.rodata,"a",@progbits
.LJTI22_0:
	.byte	(.LBB22_18-.LBB22_9)>>2
	.byte	(.LBB22_11-.LBB22_9)>>2
	.byte	(.LBB22_9-.LBB22_9)>>2
	.byte	(.LBB22_9-.LBB22_9)>>2
	.byte	(.LBB22_9-.LBB22_9)>>2
	.byte	(.LBB22_9-.LBB22_9)>>2
	.byte	(.LBB22_9-.LBB22_9)>>2
	.byte	(.LBB22_23-.LBB22_9)>>2
	.byte	(.LBB22_23-.LBB22_9)>>2
	.byte	(.LBB22_23-.LBB22_9)>>2
	.byte	(.LBB22_23-.LBB22_9)>>2
	.byte	(.LBB22_23-.LBB22_9)>>2
	.byte	(.LBB22_19-.LBB22_9)>>2
	.byte	(.LBB22_19-.LBB22_9)>>2
	.byte	(.LBB22_19-.LBB22_9)>>2
	.byte	(.LBB22_18-.LBB22_9)>>2
	.byte	(.LBB22_13-.LBB22_9)>>2
	.byte	(.LBB22_9-.LBB22_9)>>2
	.byte	(.LBB22_11-.LBB22_9)>>2
	.byte	(.LBB22_11-.LBB22_9)>>2
	.byte	(.LBB22_11-.LBB22_9)>>2
	.byte	(.LBB22_9-.LBB22_9)>>2
	.byte	(.LBB22_18-.LBB22_9)>>2
	.byte	(.LBB22_18-.LBB22_9)>>2

	.text
	.p2align	2
	.type	ebc_lut_update,@function
ebc_lut_update:
	sub	sp, sp, #112
	str	x30, [x18], #8
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	stp	x24, x23, [sp, #64]
	mov	w9, #34916
	stp	x22, x21, [sp, #80]
	mov	w21, w1
	stp	x20, x19, [sp, #96]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	w20, w2
	mov	x19, x0
	mov	w24, #34888
	stur	x8, [x29, #-8]
	mov	w8, #25
	ldr	w3, [x0, x9]
	stur	w8, [x29, #-12]
	tbnz	w3, #31, .LBB23_5
	ldr	w8, [x19, #2088]
	stur	w3, [x29, #-12]
	tbz	w8, #31, .LBB23_29
.LBB23_2:
	cmp	w3, #51
	b.lo	.LBB23_12
	ldr	w8, [x19, #2088]
	tbz	w8, #31, .LBB23_33
.LBB23_4:
	mov	w3, #50
	stur	w3, [x29, #-12]
	b	.LBB23_12
.LBB23_5:
	ldr	x0, [x19, #16]
	cbz	x0, .LBB23_10
	ldr	x8, [x0, #56]
	sub	x1, x29, #12
	blr	x8
	mov	w8, w0
	cbnz	w8, .LBB23_11
.LBB23_7:
	ldur	w3, [x29, #-12]
	tbz	w3, #31, .LBB23_2
.LBB23_8:
	ldr	w8, [x19, #2088]
	tbz	w8, #31, .LBB23_37
.LBB23_9:
	mov	w3, wzr
	stur	wzr, [x29, #-12]
	b	.LBB23_12
.LBB23_10:
	ldr	x0, [x19, #104]
	sub	x1, x29, #12
	bl	thermal_zone_get_temp
	ldursw	x8, [x29, #-12]
	mov	w9, #19923
	movk	w9, #4194, lsl #16
	mul	x8, x8, x9
	lsr	x9, x8, #63
	asr	x8, x8, #38
	add	w9, w8, w9
	mov	w8, w0
	stur	w9, [x29, #-12]
	cbz	w8, .LBB23_7
.LBB23_11:
	mov	w3, #25
	ldr	w9, [x19, #2088]
	stur	w3, [x29, #-12]
	tbz	w9, #31, .LBB23_36
.LBB23_12:
	mov	w0, w3
	bl	ebc_overlay_temp_fix
	mov	w22, w0
	ldur	w1, [x29, #-12]
	mov	w0, w21
	bl	ebc_normal_temp_fix
	mov	w23, w0
	and	w3, w22, #0xffff
	cmp	w3, #51
	b.lo	.LBB23_15
	ldr	w8, [x19, #2088]
	cmp	w8, #1
	b.ge	.LBB23_30
.LBB23_14:
	ldur	w22, [x29, #-12]
.LBB23_15:
	add	x24, x19, x24
	and	w3, w23, #0xffff
	cmp	w3, #51
	b.lo	.LBB23_18
	ldr	w8, [x19, #2088]
	cmp	w8, #1
	b.ge	.LBB23_31
.LBB23_17:
	ldur	w23, [x29, #-12]
.LBB23_18:
	ldr	w8, [x19, #2088]
	cmp	w8, #1
	b.ge	.LBB23_28
.LBB23_19:
	ldr	w10, [x19, #2100]
	mov	w9, #32
	ldrb	w8, [x24, #32]
	cmp	w21, #16
	ldp	w11, w12, [x24, #80]
	cset	w13, eq
	cmp	w10, #0
	orr	w2, w23, w22, lsl #8
	stp	w9, w8, [sp, #8]
	cset	w8, eq
	ldr	w9, [x24, #60]
	add	x0, x19, #1800
	add	x3, sp, #8
	mov	w1, w20
	stp	w11, w12, [sp, #16]
	stp	w13, w8, [sp, #24]
	str	w9, [sp, #32]
	bl	epd_lut_get
	tbnz	w0, #31, .LBB23_25
	mov	w20, w0
	tbz	w0, #1, .LBB23_22
	ldr	w8, [x19, #2088]
	cmp	w8, #1
	b.ge	.LBB23_34
.LBB23_22:
	tbz	w20, #0, .LBB23_26
.LBB23_23:
	ldr	w8, [x19, #2088]
	cmp	w8, #1
	b.ge	.LBB23_35
.LBB23_24:
	mov	w8, #1
	strb	w8, [x24]
	b	.LBB23_26
.LBB23_25:
	ldr	w8, [x19, #2088]
	cmp	w8, #1
	b.ge	.LBB23_32
.LBB23_26:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB23_38
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x29, x30, [sp, #48]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #112
	ret
.LBB23_28:
	adrp	x1, .L.str.169
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	and	w3, w22, #0xffff
	and	w4, w23, #0xffff
	ldur	w5, [x29, #-12]
	add	x1, x1, :lo12:.L.str.169
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB23_19
.LBB23_29:
	adrp	x1, .L.str.163
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.163
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	ldur	w3, [x29, #-12]
	tbz	w3, #31, .LBB23_2
	b	.LBB23_8
.LBB23_30:
	adrp	x1, .L.str.167
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.167
	ldur	w4, [x29, #-12]
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB23_14
.LBB23_31:
	adrp	x1, .L.str.168
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.168
	ldur	w4, [x29, #-12]
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB23_17
.LBB23_32:
	adrp	x1, .L.str.170
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.170
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB23_26
.LBB23_33:
	adrp	x1, .L.str.165
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.165
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB23_4
.LBB23_34:
	adrp	x1, .L.str.171
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.171
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	tbnz	w20, #0, .LBB23_23
	b	.LBB23_26
.LBB23_35:
	adrp	x1, .L.str.172
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.172
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB23_24
.LBB23_36:
	adrp	x1, .L.str.166
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.166
	add	x2, x2, :lo12:.L.str.118
	mov	w3, w8
	bl	_dev_info
	ldur	w3, [x29, #-12]
	b	.LBB23_12
.LBB23_37:
	adrp	x1, .L.str.164
	adrp	x2, .L.str.118
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.164
	add	x2, x2, :lo12:.L.str.118
	bl	_dev_info
	b	.LBB23_9
.LBB23_38:
	bl	__stack_chk_fail
.Lfunc_end23:
	.size	ebc_lut_update, .Lfunc_end23-ebc_lut_update

	.p2align	2
	.type	fast_update_to_auto_image,@function
fast_update_to_auto_image:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-96]!
	adrp	x8, global_ebc
	stp	x28, x27, [sp, #16]
	stp	x26, x25, [sp, #32]
	mov	x29, sp
	stp	x24, x23, [sp, #48]
	ldr	x11, [x8, :lo12:global_ebc]
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	ldr	w8, [x11, #192]
	subs	w9, w8, #1
	b.lt	.LBB24_40
	mov	w12, #34596
	ldrsw	x11, [x11, #188]
	add	x14, x0, x12
	ldr	x7, [x0, #1472]
	ldr	x20, [x0, #1464]
	mov	w4, #1
	sub	w1, w11, #1
	mov	w10, wzr
	ldr	w3, [x14]
	neg	x15, x11
	ldr	x12, [x0, #1248]
	add	x2, x1, #1
	ldr	x13, [x0, #1176]
	sub	x4, x4, x11
	ldr	w14, [x14, #40]
	sub	w3, w3, #1
	ldr	x17, [x0, #1104]
	add	x6, x11, #1
	ldr	x16, [x0, #1032]
	mov	w19, #5
	ldr	x5, [x0, #960]
	mov	w21, #10
	ldr	x7, [x7, #8]
	ldr	x20, [x20, #8]
	b	.LBB24_5
.LBB24_2:
	add	x17, x17, x23
	add	x12, x12, x23
	add	x13, x13, x23
	add	x17, x17, #1
	add	x16, x16, x23
	add	x5, x5, x23
	add	x20, x20, x23
.LBB24_3:
	add	x7, x7, x2
.LBB24_4:
	add	w10, w10, #1
	cmp	w10, w8
	b.eq	.LBB24_40
.LBB24_5:
	cmp	w11, #1
	b.lt	.LBB24_4
	ldrb	w22, [x20]
	ldrb	w23, [x5]
	cmp	w22, w23
	b.eq	.LBB24_18
	ldrb	w24, [x7]
	cmp	w24, #255
	b.ne	.LBB24_18
	eor	w22, w23, w22
	cmp	w22, #32
	b.lo	.LBB24_15
	ldrb	w22, [x17]
	orr	w22, w22, w19
	strb	w22, [x17]
	cbz	w10, .LBB24_11
	ldrb	w22, [x17, x15]
	orr	w22, w22, w21
	strb	w22, [x17, x15]
.LBB24_11:
	cmp	w10, w9
	b.ge	.LBB24_13
	ldrb	w22, [x17, x11]
	orr	w22, w22, w21
	strb	w22, [x17, x11]
.LBB24_13:
	cbz	w1, .LBB24_15
	ldrb	w22, [x17, #1]
	orr	w22, w22, w21
	strb	w22, [x17, #1]
.LBB24_15:
	ldrb	w22, [x5]
	strb	w22, [x16]
	ldrb	w22, [x20]
	strb	w22, [x5]
	ldrb	w22, [x12]
	cbz	w22, .LBB24_37
.LBB24_16:
	mov	w22, wzr
	strb	wzr, [x12]
.LBB24_17:
	strb	w22, [x13]
.LBB24_18:
	add	x20, x20, #1
	add	x5, x5, #1
	add	x16, x16, #1
	add	x13, x13, #1
	add	x12, x12, #1
	cmp	w11, #1
	b.ne	.LBB24_20
	add	x17, x17, #1
	b	.LBB24_3
.LBB24_20:
	mov	x26, xzr
	add	x22, x17, x4
	add	x24, x17, x6
	add	x25, x7, #1
	b	.LBB24_25
.LBB24_21:
	ldrb	w27, [x5, x26]
	strb	w27, [x16, x26]
	ldrb	w27, [x20, x26]
	strb	w27, [x5, x26]
	ldrb	w27, [x12, x26]
	cbz	w27, .LBB24_34
.LBB24_22:
	mov	w27, wzr
	strb	wzr, [x12, x26]
.LBB24_23:
	strb	w27, [x13, x26]
.LBB24_24:
	mov	x26, x23
	cmp	w1, w23
	b.eq	.LBB24_2
.LBB24_25:
	ldrb	w27, [x20, x26]
	add	x23, x26, #1
	ldrb	w28, [x5, x26]
	cmp	w27, w28
	b.eq	.LBB24_24
	ldrb	w30, [x25, x26]
	cmp	w30, #255
	b.ne	.LBB24_24
	eor	w27, w28, w27
	cmp	w27, #32
	b.lo	.LBB24_21
	add	x27, x17, x26
	ldrb	w28, [x27, #1]
	orr	w28, w28, w19
	strb	w28, [x27, #1]
	cbz	w10, .LBB24_30
	ldrb	w27, [x22, x26]
	orr	w27, w27, w21
	strb	w27, [x22, x26]
.LBB24_30:
	cmp	w10, w9
	b.ge	.LBB24_32
	ldrb	w27, [x24, x26]
	orr	w27, w27, w21
	strb	w27, [x24, x26]
.LBB24_32:
	ldrb	w27, [x17, x26]
	cmp	w23, w1
	orr	w27, w27, w21
	strb	w27, [x17, x26]
	b.ge	.LBB24_21
	add	x27, x17, x26
	ldrb	w28, [x27, #2]
	orr	w28, w28, w21
	strb	w28, [x27, #2]
	b	.LBB24_21
.LBB24_34:
	ldrb	w27, [x13, x26]
	cbz	w27, .LBB24_22
	cmp	w3, w27
	b.le	.LBB24_22
	add	w27, w14, w27
	sub	w27, w3, w27
	bic	w27, w27, w27, asr #31
	b	.LBB24_23
.LBB24_37:
	ldrb	w22, [x13]
	cbz	w22, .LBB24_16
	cmp	w3, w22
	b.le	.LBB24_16
	add	w22, w14, w22
	sub	w22, w3, w22
	bic	w22, w22, w22, asr #31
	b	.LBB24_17
.LBB24_40:
	ldr	w8, [x0, #1784]
	cmp	w8, #2
	b.ge	.LBB24_42
.LBB24_41:
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	x29, x30, [sp], #96
	ldr	x30, [x18, #-8]!
	ret
.LBB24_42:
	adrp	x1, .L.str.180
	adrp	x2, .L.str.159
	ldr	x0, [x0]
	add	x1, x1, :lo12:.L.str.180
	add	x2, x2, :lo12:.L.str.159
	bl	_dev_info
	b	.LBB24_41
.Lfunc_end24:
	.size	fast_update_to_auto_image, .Lfunc_end24-fast_update_to_auto_image

	.p2align	2
	.type	write_buffer_to_file,@function
write_buffer_to_file:
	sub	sp, sp, #80
	str	x30, [x18], #8
	stp	x29, x30, [sp, #32]
	add	x29, sp, #32
	stp	x22, x21, [sp, #48]
	stp	x20, x19, [sp, #64]
	mrs	x8, SP_EL0
	mov	x19, x2
	ldr	x8, [x8, #1584]
	cmp	x2, #3
	stur	x8, [x29, #-8]
	stur	w3, [x29, #-12]
	str	xzr, [sp, #8]
	b.hi	.LBB25_2
	adrp	x0, .L.str.138
	mov	x1, x19
	add	x0, x0, :lo12:.L.str.138
	bl	_printk
	b	.LBB25_10
.LBB25_2:
	mov	x22, x1
	mov	w1, #1089
	mov	w2, #420
	mov	x20, x0
	bl	filp_open
	cmn	x0, #4095
	b.lo	.LBB25_4
	adrp	x0, .L.str.139
	mov	x1, x20
	add	x0, x0, :lo12:.L.str.139
	bl	_printk
	b	.LBB25_10
.LBB25_4:
	sub	x2, x19, #4
	add	x3, sp, #8
	mov	x1, x22
	mov	x21, x0
	bl	kernel_write
	tbz	x0, #63, .LBB25_6
	mov	x1, x0
	adrp	x0, .L.str.140
	add	x0, x0, :lo12:.L.str.140
	b	.LBB25_8
.LBB25_6:
	sub	x1, x29, #12
	add	x3, sp, #8
	mov	x0, x21
	mov	w2, #4
	bl	kernel_write
	tbz	x0, #63, .LBB25_9
	mov	x1, x0
	adrp	x0, .L.str.141
	add	x0, x0, :lo12:.L.str.141
.LBB25_8:
	bl	_printk
	mov	x0, x21
	mov	x1, xzr
	bl	filp_close
	b	.LBB25_10
.LBB25_9:
	mov	x0, x21
	mov	x1, xzr
	bl	filp_close
	adrp	x0, .L.str.142
	mov	x1, x19
	add	x0, x0, :lo12:.L.str.142
	mov	x2, x20
	bl	_printk
.LBB25_10:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB25_12
	ldp	x20, x19, [sp, #64]
	ldp	x22, x21, [sp, #48]
	ldp	x29, x30, [sp, #32]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #80
	ret
.LBB25_12:
	bl	__stack_chk_fail
.Lfunc_end25:
	.size	write_buffer_to_file, .Lfunc_end25-write_buffer_to_file

	.p2align	2
	.type	ebc_dump_lut_data,@function
ebc_dump_lut_data:
	sub	sp, sp, #112
	str	x30, [x18], #8
	stp	x22, x21, [sp, #80]
	mov	x22, x0
	str	x1, [sp]
	mov	w0, #262144
	mov	w1, #3520
	stp	x29, x30, [sp, #16]
	stp	x28, x27, [sp, #32]
	add	x29, sp, #16
	stp	x26, x25, [sp, #48]
	stp	x24, x23, [sp, #64]
	stp	x20, x19, [sp, #96]
	bl	kmalloc_large
	ldr	w19, [x22, #1496]
	str	x0, [sp, #8]
	lsl	w4, w19, #8
	cmp	w4, #4, lsl #12
	b.le	.LBB26_3
	ldr	w8, [x22, #1784]
	tbnz	w8, #31, .LBB26_10
	adrp	x1, .L.str.143
	adrp	x2, .L.str.144
	ldr	x0, [x22]
	add	x1, x1, :lo12:.L.str.143
	add	x2, x2, :lo12:.L.str.144
	mov	w3, w19
	bl	_dev_info
	b	.LBB26_10
.LBB26_3:
	adrp	x24, .L.str.146
	mov	x22, xzr
	lsl	x27, x19, #10
	add	x24, x24, :lo12:.L.str.146
.LBB26_4:
	mov	x26, xzr
	lsl	x28, x22, #1
	ldr	x25, [sp]
.LBB26_5:
	adrp	x0, .L.str.145
	mov	w1, w26
	add	x0, x0, :lo12:.L.str.145
	mov	w2, w22
	bl	_printk
	cmp	w19, #1
	b.lt	.LBB26_8
	ldr	x9, [sp, #8]
	add	x8, x22, x26, lsl #5
	mov	x21, xzr
	mov	x20, x25
	add	x23, x9, x8
.LBB26_7:
	ldr	x8, [x20]
	mov	x0, x24
	lsr	x8, x8, x28
	and	w1, w8, #0x3
	strb	w1, [x23, w21, sxtw]
	bl	_printk
	add	x21, x21, #1024
	add	x20, x20, #256
	cmp	x27, x21
	b.ne	.LBB26_7
.LBB26_8:
	adrp	x0, .L.str.147
	add	x0, x0, :lo12:.L.str.147
	bl	_printk
	add	x26, x26, #1
	add	x25, x25, #8
	cmp	x26, #32
	b.ne	.LBB26_5
	add	x22, x22, #1
	cmp	x22, #32
	b.ne	.LBB26_4
.LBB26_10:
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	x29, x30, [sp, #16]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #112
	ret
.Lfunc_end26:
	.size	ebc_dump_lut_data, .Lfunc_end26-ebc_dump_lut_data

	.p2align	2
	.type	ebc_logo_free_reserved_area,@function
ebc_logo_free_reserved_area:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-96]!
	add	x8, x1, #4095
	stp	x22, x21, [sp, #64]
	stp	x20, x19, [sp, #80]
	and	x20, x0, #0xfffffffffffff000
	and	x21, x8, #0xfffffffffffff000
	str	x27, [sp, #16]
	cmp	x20, x21
	stp	x26, x25, [sp, #32]
	stp	x24, x23, [sp, #48]
	mov	x29, sp
	b.hs	.LBB27_13
	adrp	x22, memstart_addr
	lsr	x8, x0, #6
	mov	x9, #-8589934592
	and	x8, x8, #0x3ffffffffffffc0
	mov	x23, #281474976706560
	adrp	x24, mem_section
	add	x25, x8, x9
	ldr	x8, [x22, :lo12:memstart_addr]
	mov	w26, #4096
	mov	w27, #1
	b	.LBB27_5
.Ltmp19:
.LBB27_2:
	add	x8, x25, x8
	//APP
	// atomic64_andnot
	prfm	pstl1strm, [x8]
.Ltmp20:
	ldxr	x9, [x8]
	bic	x9, x9, x26
	stxr	w10, x9, [x8]
	cbnz	w10, .Ltmp20
	//NO_APP
.LBB27_3:
	mov	x0, x19
	mov	w1, wzr
	str	w27, [x19, #52]
	bl	__free_pages
	mov	x0, x19
	mov	w1, #1
	bl	adjust_managed_page_count
	ldr	x8, [x22, :lo12:memstart_addr]
.LBB27_4:
	add	x20, x20, #1, lsl #12
	add	x25, x25, #64
	cmp	x20, x21
	b.hs	.LBB27_13
.LBB27_5:
	cmp	x20, x23
	b.hi	.LBB27_4
	ldr	x9, [x24, :lo12:mem_section]
	cbz	x9, .LBB27_4
	lsr	x10, x20, #32
	and	x10, x10, #0xfffffff8
	ldr	x9, [x9, x10]
	lsr	x10, x20, #27
	cmp	x9, #0
	add	x10, x9, w10, uxtb #4
	ccmp	x10, #0, #4, ne
	b.eq	.LBB27_4
	ldr	x10, [x10]
	tbz	w10, #1, .LBB27_4
	tbnz	w10, #3, .LBB27_11
	ubfx	x10, x20, #27, #8
	add	x9, x9, x10, lsl #4
	lsr	x10, x20, #21
	ldr	x9, [x9, #8]
	ldr	x9, [x9]
	lsr	x9, x9, x10
	tbz	w9, #0, .LBB27_4
.LBB27_11:
	asr	x8, x8, #12
	sub	x19, x25, x8, lsl #6
	neg	x8, x8, lsl #6
	//APP
.Ltmp21:
	b	.Ltmp19
.Ltmp22:
	.section	.altinstructions,"a",@progbits
.Ltmp23:
	.word	.Ltmp21-.Ltmp23
.Ltmp24:
	.word	alt_cb_patch_nops-.Ltmp24
	.hword	32794
	.byte	.Ltmp22-.Ltmp21
	.byte	.Ltmp25-.Ltmp26
	.text

.Ltmp26:
.Ltmp25:

	//NO_APP
	add	x8, x25, x8
	//APP
	stclr	x26, [x8]

	//NO_APP
	b	.LBB27_3
.LBB27_13:
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldr	x27, [sp, #16]
	ldp	x29, x30, [sp], #96
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end27:
	.size	ebc_logo_free_reserved_area, .Lfunc_end27-ebc_logo_free_reserved_area

	.p2align	2
	.type	ebc_io_ctl,@function
ebc_io_ctl:
	sub	sp, sp, #432
	str	x30, [x18], #8
	stp	x29, x30, [sp, #352]
	add	x29, sp, #352
	stp	x28, x25, [sp, #368]
	stp	x24, x23, [sp, #384]
	adrp	x24, global_ebc
	stp	x22, x21, [sp, #400]
	stp	x20, x19, [sp, #416]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	stur	x8, [x29, #-8]
	sub	w8, w1, #7, lsl #12
	ldr	x23, [x0, #200]
	cmp	w8, #38
	ldr	x21, [x24, :lo12:global_ebc]
	stur	wzr, [x29, #-16]
	stp	xzr, xzr, [x29, #-32]
	stp	xzr, xzr, [x29, #-48]
	stp	xzr, xzr, [x29, #-64]
	stp	xzr, xzr, [x29, #-80]
	b.hi	.LBB28_114
	mov	w9, #34892
	add	x22, x21, x9
	adrp	x9, .LJTI28_0
	add	x9, x9, :lo12:.LJTI28_0
	adr	x10, .LBB28_2
	ldrh	w11, [x9, x8, lsl #1]
	add	x10, x10, x11, lsl #2
	br	x10
.LBB28_2:
	mov	x19, x2
	cbz	x2, .LBB28_28
	cmp	w8, #38
	b.hi	.LBB28_114
	adrp	x9, .LJTI28_1
	add	x9, x9, :lo12:.LJTI28_1
	adr	x10, .LBB28_5
	ldrh	w11, [x9, x8, lsl #1]
	add	x10, x10, x11, lsl #2
	br	x10
.LBB28_5:
	ldr	w8, [x21, #2088]
	mov	w20, w1
	cmp	w8, #2
	b.ge	.LBB28_117
	ldrb	w8, [x21, #2107]
	cbz	w8, .LBB28_104
.LBB28_7:
	sub	x0, x29, #80
	mov	x1, x19
	mov	w2, #68
	bl	_copy_from_user
	cbnz	x0, .LBB28_104
	mov	w8, #28710
	cmp	w20, w8
	cset	w8, eq
	strb	w8, [x22, #115]
	bl	ebc_osd_buf_clone
	cbz	x0, .LBB28_122
	ldur	w8, [x29, #-76]
	ldur	w9, [x29, #-60]
	str	w8, [x0, #32]
	ldur	x8, [x29, #-56]
	ldur	w10, [x29, #-48]
	str	w9, [x0, #40]
	stur	x8, [x0, #44]
	str	w10, [x0, #52]
	bl	ebc_add_to_osd_buf_list_tail
	b	.LBB28_38
.LBB28_10:
	bl	ebc_overlay_enable_control
	cbz	w0, .LBB28_12
	tbz	w0, #0, .LBB28_13
.LBB28_12:
	ldrb	w8, [x22, #117]
	orr	w8, w8, #0x1
	strb	w8, [x22, #117]
.LBB28_13:
	ldr	w8, [x21, #2088]
	tbnz	w8, #31, .LBB28_121
	adrp	x1, .L.str.226
	ldr	x0, [x21, #304]
	ldrb	w3, [x22, #117]
	add	x1, x1, :lo12:.L.str.226
	b	.LBB28_20
.LBB28_15:
	bl	ebc_overlay_enable_control
	cbz	w0, .LBB28_17
	tbz	w0, #0, .LBB28_18
.LBB28_17:
	ldrb	w8, [x22, #117]
	and	w8, w8, #0xfe
	strb	w8, [x22, #117]
.LBB28_18:
	ldr	w8, [x21, #2088]
	tbnz	w8, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.227
	ldrb	w3, [x22, #117]
	add	x1, x1, :lo12:.L.str.227
.LBB28_20:
	adrp	x2, .L.str.209
	add	x2, x2, :lo12:.L.str.209
	bl	_dev_info
	b	.LBB28_121
.LBB28_21:
	bl	ebc_drop_one_dsp_buf
	cbnz	w0, .LBB28_104
	b	.LBB28_121
.LBB28_22:
	ldr	w8, [x21, #2088]
	tbz	w8, #31, .LBB28_115
.LBB28_23:
	mov	w0, #2
	bl	ebc_notify
	mov	w8, #1
	mov	x0, xzr
	str	w8, [x21, #2112]
	b	.LBB28_122
.LBB28_24:
	ldr	w8, [x21, #2088]
	tbz	w8, #31, .LBB28_116
	ldr	w8, [x21, #2112]
	cbz	w8, .LBB28_27
.LBB28_26:
	mov	w0, #3
	bl	ebc_notify
.LBB28_27:
	mov	x0, xzr
	str	wzr, [x21, #2112]
	b	.LBB28_122
.LBB28_28:
	adrp	x1, .L.str.206
	adrp	x2, .L__func__.ebc_io_ctl
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.206
	add	x2, x2, :lo12:.L__func__.ebc_io_ctl
	bl	_dev_err
	mov	x0, #-14
	b	.LBB28_123
.LBB28_29:
	ldr	w8, [x21, #2088]
	cmp	w8, #2
	b.ge	.LBB28_125
.LBB28_30:
	sub	x0, x29, #80
	mov	x1, x19
	mov	w2, #68
	sub	x20, x29, #80
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	add	x0, x20, #48
	bl	ebc_empty_buf_get
	cbz	x0, .LBB28_128
	ldp	w10, w9, [x21, #188]
	ldrsw	x8, [x0, #4]
	stur	wzr, [x29, #-36]
	ldr	w11, [x21, #264]
	mov	x20, x0
	sub	x1, x29, #80
	mov	x0, x19
	stur	w8, [x29, #-80]
	mov	w2, #68
	stp	w9, w10, [x29, #-72]
	stur	w11, [x29, #-64]
	ldr	x9, [x23]
	ldr	w8, [x9, x8, lsl #2]
	stur	w8, [x29, #-16]
	bl	_copy_to_user
	cbz	w0, .LBB28_121
	mov	x0, x20
	bl	ebc_buf_release
	mov	x0, #-14
	b	.LBB28_123
.LBB28_34:
	ldr	w8, [x21, #2088]
	cmp	w8, #2
	b.ge	.LBB28_126
.LBB28_35:
	sub	x0, x29, #80
	mov	x1, x19
	mov	w2, #68
	bl	_copy_from_user
	cbnz	x0, .LBB28_104
	ldur	w0, [x29, #-80]
	bl	ebc_find_buf_by_id
	cbz	x0, .LBB28_122
	ldur	w8, [x29, #-76]
	ldp	w9, w11, [x29, #-60]
	str	w8, [x0, #32]
	ldp	w10, w12, [x29, #-52]
	ldur	w8, [x29, #-36]
	stp	w9, w11, [x0, #40]
	stp	w12, w8, [x0, #52]
	str	w10, [x0, #48]
	bl	ebc_add_to_dsp_buf_list_tail
.LBB28_38:
	ldr	x8, [x24, :lo12:global_ebc]
	add	x0, x8, #416
	bl	cancel_delayed_work_sync
	adrp	x8, ebc_task
	ldr	x0, [x8, :lo12:ebc_task]
	bl	wake_up_process
	b	.LBB28_121
.LBB28_39:
	ldp	w8, w9, [x21, #188]
	ldr	w10, [x21, #264]
	sub	x1, x29, #80
	mov	x0, x19
	mov	w2, #68
	stur	wzr, [x29, #-36]
	stp	w9, w8, [x29, #-72]
	ldp	w11, w8, [x21, #204]
	stur	w10, [x29, #-64]
	stp	w11, w8, [x29, #-44]
	bl	_copy_to_user
	cbz	x0, .LBB28_122
	adrp	x1, .L.str.213
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.213
	bl	_dev_err
	b	.LBB28_104
.LBB28_41:
	ldr	w8, [x21, #2088]
	cmp	w8, #2
	b.ge	.LBB28_127
	bl	ebc_empty_osd_buf_get
	cbz	x0, .LBB28_128
.LBB28_43:
	ldp	w10, w9, [x21, #188]
	ldrsw	x8, [x0, #4]
	stur	wzr, [x29, #-36]
	ldr	w11, [x21, #264]
	sub	x1, x29, #80
	mov	x0, x19
	mov	w2, #68
	stur	w8, [x29, #-80]
	stp	w9, w10, [x29, #-72]
	stur	w11, [x29, #-64]
	ldr	x9, [x23]
	ldr	w8, [x9, x8, lsl #2]
	stur	w8, [x29, #-16]
	bl	_copy_to_user
	b	.LBB28_122
.LBB28_44:
	mov	x0, sp
	mov	w1, wzr
	mov	w2, #272
	bl	memset
	ldr	w25, [x21, #1280]
	ldr	w24, [x21, #1352]
	ldr	w22, [x21, #1496]
	ldrb	w8, [x21, #2107]
	ldr	w20, [x21, #1568]
	cbnz	w8, .LBB28_46
	ldrb	w8, [x21, #2104]
	cbz	w8, .LBB28_104
.LBB28_46:
	mov	x0, sp
	mov	x1, x19
	mov	w2, #272
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldp	w8, w9, [x21, #188]
	str	w25, [sp]
	sxtw	x10, w25
	mov	x1, sp
	mov	x0, x19
	mov	w2, #272
	stp	w9, w8, [sp, #8]
	ldr	x11, [x23]
	ldr	w10, [x11, x10, lsl #2]
	stp	w9, w8, [sp, #76]
	stp	w10, w24, [sp, #64]
	sxtw	x10, w24
	ldr	x11, [x23]
	ldr	w10, [x11, x10, lsl #2]
	stp	w9, w8, [sp, #144]
	sxtw	x8, w22
	stp	w10, w22, [sp, #132]
	ldr	x9, [x23]
	ldr	w8, [x9, x8, lsl #2]
	sxtw	x9, w20
	stp	w8, w20, [sp, #200]
	ldr	w8, [x21, #188]
	str	w8, [sp, #216]
	ldr	w8, [x21, #192]
	str	w8, [sp, #212]
	ldr	x8, [x23]
	ldr	w8, [x8, x9, lsl #2]
	str	w8, [sp, #268]
	b	.LBB28_84
.LBB28_48:
	mov	w8, #1
	b	.LBB28_86
.LBB28_49:
	add	x1, x21, #2072
	b	.LBB28_87
.LBB28_50:
	mov	w8, #-1
	ldrb	w9, [x21, #2104]
	str	w8, [sp]
	cbz	w9, .LBB28_121
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w3, [sp]
	tbnz	w3, #31, .LBB28_118
	cmp	w3, #11
	b.lo	.LBB28_119
	mov	w8, #10
	str	w8, [x22, #36]
	b	.LBB28_120
.LBB28_55:
	ldr	w8, [x22, #40]
	ldrb	w9, [x21, #2104]
	str	w8, [sp]
	cbz	w9, .LBB28_121
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w3, [sp]
	ldr	w9, [x21, #2088]
	cmn	w3, #1
	csinc	w8, w3, wzr, ne
	str	w8, [x22, #40]
	tbnz	w9, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.218
	add	x1, x1, :lo12:.L.str.218
	b	.LBB28_20
.LBB28_59:
	ldrb	w8, [x21, #2105]
	b	.LBB28_86
.LBB28_60:
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	str	wzr, [sp]
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w3, [sp]
	ldr	w8, [x21, #516]
	cmp	w3, #1
	b.lt	.LBB28_63
	cmp	w3, w8
	b.le	.LBB28_64
.LBB28_63:
	mov	w3, w8
	str	w8, [sp]
.LBB28_64:
	ldr	w8, [x21, #2088]
	str	w3, [x22, #104]
	tbnz	w8, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.220
	add	x1, x1, :lo12:.L.str.220
	b	.LBB28_20
.LBB28_66:
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	str	wzr, [sp]
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w3, [sp]
	cmp	w3, #11
	b.lo	.LBB28_109
	str	wzr, [sp]
	b	.LBB28_111
.LBB28_69:
	mov	w8, #-1
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	str	w8, [sp]
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w3, [sp]
	ldr	w8, [x21, #2088]
	str	w3, [x22, #24]
	tbnz	w8, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.222
	add	x1, x1, :lo12:.L.str.222
	b	.LBB28_20
.LBB28_72:
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	str	wzr, [sp]
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w8, [sp]
	ldr	w10, [x21, #2088]
	cmp	w8, #0
	cset	w9, ne
	strb	w9, [x22, #28]
	tbnz	w10, #31, .LBB28_121
	ldr	x0, [x21, #304]
	cmp	w8, #0
	adrp	x1, .L.str.223
	cset	w3, ne
	add	x1, x1, :lo12:.L.str.223
	b	.LBB28_20
.LBB28_75:
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	str	wzr, [sp]
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldrsw	x8, [sp]
	mov	w9, #26215
	movk	w9, #26214, lsl #16
	add	w10, w8, #9
	mul	x9, x8, x9
	cmp	w10, #19
	mov	w10, #39
	ccmp	x8, x10, #0, hs
	lsr	x8, x9, #63
	asr	x9, x9, #34
	add	w8, w9, w8
	csinc	w3, w8, wzr, le
	ldr	w8, [x21, #2088]
	str	w3, [x22, #80]
	tbnz	w8, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.224
	add	x1, x1, :lo12:.L.str.224
	b	.LBB28_20
.LBB28_78:
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	str	wzr, [sp]
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w8, [sp]
	ldr	w10, [x21, #2088]
	cmp	w8, #0
	cset	w9, ne
	strb	w9, [x22, #84]
	tbnz	w10, #31, .LBB28_121
	ldr	x0, [x21, #304]
	cmp	w8, #0
	adrp	x1, .L.str.225
	cset	w3, ne
	add	x1, x1, :lo12:.L.str.225
	b	.LBB28_20
.LBB28_81:
	sub	x0, x29, #80
	mov	x1, x19
	mov	w2, #68
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	x8, [x21, #1768]
	cbz	x8, .LBB28_128
	ldp	w10, w9, [x21, #188]
	ldrsw	x8, [x8, #4]
	stur	wzr, [x29, #-36]
	ldr	w11, [x21, #264]
	sub	x1, x29, #80
	mov	x0, x19
	mov	w2, #68
	stur	w8, [x29, #-80]
	stp	w9, w10, [x29, #-72]
	stur	w11, [x29, #-64]
	ldr	x9, [x23]
	ldr	w8, [x9, x8, lsl #2]
	stur	w8, [x29, #-16]
.LBB28_84:
	bl	_copy_to_user
	cbnz	w0, .LBB28_104
	b	.LBB28_121
.LBB28_85:
	bl	epd_lut_get_wf_bit
	cmp	w0, #32
	cset	w8, eq
.LBB28_86:
	str	w8, [sp]
	mov	x1, sp
.LBB28_87:
	mov	x0, x19
	mov	w2, #4
	bl	_copy_to_user
	b	.LBB28_122
.LBB28_88:
	mov	w8, #1
	ldrb	w9, [x21, #2105]
	str	w8, [sp]
	cbz	w9, .LBB28_121
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w8, [sp]
	str	w8, [x22, #76]
	b	.LBB28_121
.LBB28_91:
	ldr	w8, [x22, #32]
	ldrb	w9, [x21, #2104]
	str	w8, [sp]
	cbz	w9, .LBB28_121
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w8, [sp]
	cmn	w8, #1
	csinc	w3, w8, wzr, ne
	ldr	w8, [x21, #2088]
	str	w3, [x22, #32]
	tbnz	w8, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.217
	add	x1, x1, :lo12:.L.str.217
	b	.LBB28_20
.LBB28_95:
	ldrb	w8, [x21, #2109]
	str	wzr, [sp]
	cbz	w8, .LBB28_121
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w8, [sp]
	str	w8, [x22]
	b	.LBB28_121
.LBB28_98:
	stp	xzr, xzr, [sp, #48]
	stp	xzr, xzr, [sp, #32]
	stp	xzr, xzr, [sp, #16]
	stp	xzr, xzr, [sp]
	bl	epd_lut_get_wf_version
	adrp	x1, .L.str.207
	mov	x2, x0
	add	x1, x1, :lo12:.L.str.207
	mov	x0, sp
	bl	sprintf
	mov	x1, sp
	mov	x0, x19
	mov	w2, #64
	bl	_copy_to_user
	b	.LBB28_122
.LBB28_99:
	ldr	w8, [x22, #44]
	ldrb	w9, [x21, #2104]
	str	w8, [sp]
	cbz	w9, .LBB28_121
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	bl	_copy_from_user
	cbnz	w0, .LBB28_104
	ldr	w3, [sp]
	ldr	w9, [x21, #2088]
	sub	w8, w3, #1
	cmp	w8, #2
	mov	w8, #2
	csel	w8, w3, w8, lo
	str	w8, [x22, #44]
	tbnz	w9, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.219
	add	x1, x1, :lo12:.L.str.219
	b	.LBB28_20
.LBB28_103:
	bl	ebc_overlay_enable_control
	mov	w20, w0
	mov	x0, sp
	mov	x1, x19
	mov	w2, #4
	str	wzr, [sp]
	bl	_copy_from_user
	cbz	w0, .LBB28_105
.LBB28_104:
	mov	x0, #-14
	b	.LBB28_123
.LBB28_105:
	tbz	w20, #1, .LBB28_107
	ldr	w8, [sp]
	ldrb	w9, [x22, #117]
	cmp	w8, #0
	cset	w8, ne
	and	w9, w9, #0xfffffffd
	orr	w8, w9, w8, lsl #1
	strb	w8, [x22, #117]
.LBB28_107:
	ldr	w8, [x21, #2088]
	tbnz	w8, #31, .LBB28_121
	adrp	x1, .L.str.228
	adrp	x2, .L.str.209
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.228
	ldr	w3, [sp]
	add	x2, x2, :lo12:.L.str.209
	ldrb	w4, [x22, #117]
	bl	_dev_info
	b	.LBB28_121
.LBB28_109:
	cbz	w3, .LBB28_111
	mov	w8, #1
	b	.LBB28_112
.LBB28_111:
	mov	w8, wzr
	mov	w3, wzr
.LBB28_112:
	ldr	w9, [x21, #2088]
	strb	w8, [x22, #97]
	str	w3, [x22, #108]
	tbnz	w9, #31, .LBB28_121
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.221
	add	x1, x1, :lo12:.L.str.221
	b	.LBB28_20
.LBB28_114:
	adrp	x1, .L.str.229
	adrp	x2, .L__func__.ebc_io_ctl
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.229
	add	x2, x2, :lo12:.L__func__.ebc_io_ctl
	bl	_dev_err
	b	.LBB28_121
.LBB28_115:
	adrp	x1, .L.str.214
	adrp	x2, .L.str.209
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.214
	add	x2, x2, :lo12:.L.str.209
	bl	_dev_info
	b	.LBB28_23
.LBB28_116:
	adrp	x1, .L.str.215
	adrp	x2, .L.str.209
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.215
	add	x2, x2, :lo12:.L.str.209
	bl	_dev_info
	ldr	w8, [x21, #2112]
	cbnz	w8, .LBB28_26
	b	.LBB28_27
.LBB28_117:
	adrp	x1, .L.str.212
	adrp	x2, .L.str.209
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.212
	add	x2, x2, :lo12:.L.str.209
	bl	_dev_info
	ldrb	w8, [x21, #2107]
	cbnz	w8, .LBB28_7
	b	.LBB28_104
.LBB28_118:
	ldrb	w8, [x21, #2104]
	cmp	w8, #0
	mov	w8, #10
	csel	w8, wzr, w8, eq
	str	w8, [x22, #36]
	b	.LBB28_120
.LBB28_119:
	str	w3, [x22, #36]
.LBB28_120:
	ldr	w8, [x21, #2088]
	tbz	w8, #31, .LBB28_129
.LBB28_121:
	mov	x0, xzr
.LBB28_122:
	sxtw	x0, w0
.LBB28_123:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB28_130
	ldp	x20, x19, [sp, #416]
	ldp	x22, x21, [sp, #400]
	ldp	x24, x23, [sp, #384]
	ldp	x28, x25, [sp, #368]
	ldp	x29, x30, [sp, #352]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #432
	ret
.LBB28_125:
	adrp	x1, .L.str.210
	adrp	x2, .L.str.209
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.210
	add	x2, x2, :lo12:.L.str.209
	bl	_dev_info
	b	.LBB28_30
.LBB28_126:
	adrp	x1, .L.str.211
	adrp	x2, .L.str.209
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.211
	add	x2, x2, :lo12:.L.str.209
	bl	_dev_info
	b	.LBB28_35
.LBB28_127:
	adrp	x1, .L.str.208
	adrp	x2, .L.str.209
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.208
	add	x2, x2, :lo12:.L.str.209
	bl	_dev_info
	bl	ebc_empty_osd_buf_get
	cbnz	x0, .LBB28_43
.LBB28_128:
	mov	x0, #-1
	b	.LBB28_123
.LBB28_129:
	ldr	x0, [x21, #304]
	adrp	x1, .L.str.216
	add	x1, x1, :lo12:.L.str.216
	b	.LBB28_20
.LBB28_130:
	bl	__stack_chk_fail
.Lfunc_end28:
	.size	ebc_io_ctl, .Lfunc_end28-ebc_io_ctl
	.section	.rodata,"a",@progbits
	.p2align	1
.LJTI28_0:
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_10-.LBB28_2)>>2
	.hword	(.LBB28_15-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_114-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_21-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_22-.LBB28_2)>>2
	.hword	(.LBB28_24-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.hword	(.LBB28_2-.LBB28_2)>>2
	.p2align	1
.LJTI28_1:
	.hword	(.LBB28_29-.LBB28_5)>>2
	.hword	(.LBB28_34-.LBB28_5)>>2
	.hword	(.LBB28_39-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_10-.LBB28_5)>>2
	.hword	(.LBB28_15-.LBB28_5)>>2
	.hword	(.LBB28_41-.LBB28_5)>>2
	.hword	(.LBB28_5-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_44-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_114-.LBB28_5)>>2
	.hword	(.LBB28_48-.LBB28_5)>>2
	.hword	(.LBB28_21-.LBB28_5)>>2
	.hword	(.LBB28_49-.LBB28_5)>>2
	.hword	(.LBB28_22-.LBB28_5)>>2
	.hword	(.LBB28_24-.LBB28_5)>>2
	.hword	(.LBB28_50-.LBB28_5)>>2
	.hword	(.LBB28_55-.LBB28_5)>>2
	.hword	(.LBB28_59-.LBB28_5)>>2
	.hword	(.LBB28_60-.LBB28_5)>>2
	.hword	(.LBB28_66-.LBB28_5)>>2
	.hword	(.LBB28_69-.LBB28_5)>>2
	.hword	(.LBB28_72-.LBB28_5)>>2
	.hword	(.LBB28_75-.LBB28_5)>>2
	.hword	(.LBB28_78-.LBB28_5)>>2
	.hword	(.LBB28_81-.LBB28_5)>>2
	.hword	(.LBB28_85-.LBB28_5)>>2
	.hword	(.LBB28_88-.LBB28_5)>>2
	.hword	(.LBB28_91-.LBB28_5)>>2
	.hword	(.LBB28_95-.LBB28_5)>>2
	.hword	(.LBB28_98-.LBB28_5)>>2
	.hword	(.LBB28_99-.LBB28_5)>>2
	.hword	(.LBB28_103-.LBB28_5)>>2
	.hword	(.LBB28_5-.LBB28_5)>>2

	.text
	.p2align	2
	.type	ebc_open,@function
ebc_open:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-64]!
	adrp	x9, kmalloc_caches+48
	adrp	x8, global_ebc
	stp	x20, x19, [sp, #48]
	mov	x19, x1
	mov	w1, #3520
	mov	w2, #8
	ldr	x0, [x9, :lo12:kmalloc_caches+48]
	stp	x22, x21, [sp, #32]
	ldr	x21, [x8, :lo12:global_ebc]
	stp	x24, x23, [sp, #16]
	mov	x29, sp
	bl	kmalloc_trace
	cbz	x0, .LBB29_4
	ldrsw	x8, [x21, #524]
	mov	x20, x0
	mov	w1, #3520
	lsl	x0, x8, #2
	bl	__kmalloc
	str	x0, [x20]
	cbz	x0, .LBB29_5
	ldr	w8, [x21, #528]
	cmp	w8, #1
	b.lt	.LBB29_12
	mov	x22, xzr
	add	x23, x21, #712
	mov	w24, #1
	b	.LBB29_9
.LBB29_4:
	mov	w0, #-12
	b	.LBB29_33
.LBB29_5:
	mov	x0, x20
	bl	kfree
	mov	w0, #-12
	b	.LBB29_33
.Ltmp27:
.LBB29_6:
	add	x8, x8, #56
	//APP
	// atomic64_add
	prfm	pstl1strm, [x8]
.Ltmp28:
	ldxr	x9, [x8]
	add	x9, x9, #1
	stxr	w10, x9, [x8]
	cbnz	w10, .Ltmp28
	//NO_APP
.LBB29_7:
	mov	w1, #524288
	bl	dma_buf_fd
	ldursw	x8, [x23, #-8]
	ldr	x9, [x20]
	str	w0, [x9, x8, lsl #2]
	ldr	w8, [x21, #528]
.LBB29_8:
	add	x22, x22, #1
	add	x23, x23, #72
	cmp	x22, w8, sxtw
	b.ge	.LBB29_12
.LBB29_9:
	ldur	x9, [x23, #-24]
	cbz	x9, .LBB29_8
	ldr	x0, [x23]
	ldr	x8, [x0, #8]
	//APP
.Ltmp29:
	b	.Ltmp27
.Ltmp30:
	.section	.altinstructions,"a",@progbits
.Ltmp31:
	.word	.Ltmp29-.Ltmp31
.Ltmp32:
	.word	alt_cb_patch_nops-.Ltmp32
	.hword	32794
	.byte	.Ltmp30-.Ltmp29
	.byte	.Ltmp33-.Ltmp34
	.text

.Ltmp34:
.Ltmp33:

	//NO_APP
	add	x8, x8, #56
	//APP
	stadd	x24, [x8]

	//NO_APP
	b	.LBB29_7
.LBB29_12:
	ldr	x8, [x21, #1120]
	cbz	x8, .LBB29_16
	ldr	x0, [x21, #1144]
	ldr	x8, [x0, #8]
	//APP
.Ltmp36:
	b	.Ltmp35
.Ltmp37:
	.section	.altinstructions,"a",@progbits
.Ltmp38:
	.word	.Ltmp36-.Ltmp38
.Ltmp39:
	.word	alt_cb_patch_nops-.Ltmp39
	.hword	32794
	.byte	.Ltmp37-.Ltmp36
	.byte	.Ltmp40-.Ltmp41
	.text

.Ltmp41:
.Ltmp40:

	//NO_APP
	add	x8, x8, #56
	mov	w9, #1
	//APP
	stadd	x9, [x8]

	//NO_APP
.LBB29_15:
	mov	w1, #524288
	bl	dma_buf_fd
	ldrsw	x8, [x21, #1136]
	ldr	x9, [x20]
	str	w0, [x9, x8, lsl #2]
.LBB29_16:
	ldr	x8, [x21, #1264]
	cbz	x8, .LBB29_20
	ldr	x0, [x21, #1288]
	ldr	x8, [x0, #8]
	//APP
.Ltmp43:
	b	.Ltmp42
.Ltmp44:
	.section	.altinstructions,"a",@progbits
.Ltmp45:
	.word	.Ltmp43-.Ltmp45
.Ltmp46:
	.word	alt_cb_patch_nops-.Ltmp46
	.hword	32794
	.byte	.Ltmp44-.Ltmp43
	.byte	.Ltmp47-.Ltmp48
	.text

.Ltmp48:
.Ltmp47:

	//NO_APP
	add	x8, x8, #56
	mov	w9, #1
	//APP
	stadd	x9, [x8]

	//NO_APP
.LBB29_19:
	mov	w1, #524288
	bl	dma_buf_fd
	ldrsw	x8, [x21, #1280]
	ldr	x9, [x20]
	str	w0, [x9, x8, lsl #2]
.LBB29_20:
	ldr	x8, [x21, #1336]
	cbz	x8, .LBB29_24
	ldr	x0, [x21, #1360]
	ldr	x8, [x0, #8]
	//APP
.Ltmp50:
	b	.Ltmp49
.Ltmp51:
	.section	.altinstructions,"a",@progbits
.Ltmp52:
	.word	.Ltmp50-.Ltmp52
.Ltmp53:
	.word	alt_cb_patch_nops-.Ltmp53
	.hword	32794
	.byte	.Ltmp51-.Ltmp50
	.byte	.Ltmp54-.Ltmp55
	.text

.Ltmp55:
.Ltmp54:

	//NO_APP
	add	x8, x8, #56
	mov	w9, #1
	//APP
	stadd	x9, [x8]

	//NO_APP
.LBB29_23:
	mov	w1, #524288
	bl	dma_buf_fd
	ldrsw	x8, [x21, #1352]
	ldr	x9, [x20]
	str	w0, [x9, x8, lsl #2]
.LBB29_24:
	ldr	x8, [x21, #1480]
	cbz	x8, .LBB29_28
	ldr	x0, [x21, #1504]
	ldr	x8, [x0, #8]
	//APP
.Ltmp57:
	b	.Ltmp56
.Ltmp58:
	.section	.altinstructions,"a",@progbits
.Ltmp59:
	.word	.Ltmp57-.Ltmp59
.Ltmp60:
	.word	alt_cb_patch_nops-.Ltmp60
	.hword	32794
	.byte	.Ltmp58-.Ltmp57
	.byte	.Ltmp61-.Ltmp62
	.text

.Ltmp62:
.Ltmp61:

	//NO_APP
	add	x8, x8, #56
	mov	w9, #1
	//APP
	stadd	x9, [x8]

	//NO_APP
.LBB29_27:
	mov	w1, #524288
	bl	dma_buf_fd
	ldrsw	x8, [x21, #1496]
	ldr	x9, [x20]
	str	w0, [x9, x8, lsl #2]
.LBB29_28:
	ldr	x8, [x21, #1552]
	cbz	x8, .LBB29_32
	ldr	x0, [x21, #1576]
	ldr	x8, [x0, #8]
	//APP
.Ltmp64:
	b	.Ltmp63
.Ltmp65:
	.section	.altinstructions,"a",@progbits
.Ltmp66:
	.word	.Ltmp64-.Ltmp66
.Ltmp67:
	.word	alt_cb_patch_nops-.Ltmp67
	.hword	32794
	.byte	.Ltmp65-.Ltmp64
	.byte	.Ltmp68-.Ltmp69
	.text

.Ltmp69:
.Ltmp68:

	//NO_APP
	add	x8, x8, #56
	mov	w9, #1
	//APP
	stadd	x9, [x8]

	//NO_APP
.LBB29_31:
	mov	w1, #524288
	bl	dma_buf_fd
	ldrsw	x8, [x21, #1568]
	ldr	x9, [x20]
	str	w0, [x9, x8, lsl #2]
.LBB29_32:
	mov	w0, wzr
	str	x20, [x19, #200]
	str	xzr, [x19, #104]
.LBB29_33:
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldp	x24, x23, [sp, #16]
	ldp	x29, x30, [sp], #64
	ldr	x30, [x18, #-8]!
	ret
.Ltmp35:
.LBB29_34:
	add	x8, x8, #56
	//APP
	// atomic64_add
	prfm	pstl1strm, [x8]
.Ltmp70:
	ldxr	x9, [x8]
	add	x9, x9, #1
	stxr	w10, x9, [x8]
	cbnz	w10, .Ltmp70
	//NO_APP
	b	.LBB29_15
.Ltmp42:
.LBB29_35:
	add	x8, x8, #56
	//APP
	// atomic64_add
	prfm	pstl1strm, [x8]
.Ltmp71:
	ldxr	x9, [x8]
	add	x9, x9, #1
	stxr	w10, x9, [x8]
	cbnz	w10, .Ltmp71
	//NO_APP
	b	.LBB29_19
.Ltmp49:
.LBB29_36:
	add	x8, x8, #56
	//APP
	// atomic64_add
	prfm	pstl1strm, [x8]
.Ltmp72:
	ldxr	x9, [x8]
	add	x9, x9, #1
	stxr	w10, x9, [x8]
	cbnz	w10, .Ltmp72
	//NO_APP
	b	.LBB29_23
.Ltmp56:
.LBB29_37:
	add	x8, x8, #56
	//APP
	// atomic64_add
	prfm	pstl1strm, [x8]
.Ltmp73:
	ldxr	x9, [x8]
	add	x9, x9, #1
	stxr	w10, x9, [x8]
	cbnz	w10, .Ltmp73
	//NO_APP
	b	.LBB29_27
.Ltmp63:
.LBB29_38:
	add	x8, x8, #56
	//APP
	// atomic64_add
	prfm	pstl1strm, [x8]
.Ltmp74:
	ldxr	x9, [x8]
	add	x9, x9, #1
	stxr	w10, x9, [x8]
	cbnz	w10, .Ltmp74
	//NO_APP
	b	.LBB29_31
.Lfunc_end29:
	.size	ebc_open, .Lfunc_end29-ebc_open

	.p2align	2
	.type	ebc_release,@function
ebc_release:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	str	x19, [sp, #16]
	ldr	x19, [x1, #200]
	mov	x29, sp
	ldr	x0, [x19]
	cbz	x0, .LBB30_2
	bl	kfree
.LBB30_2:
	mov	x0, x19
	bl	kfree
	ldr	x19, [sp, #16]
	mov	w0, wzr
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end30:
	.size	ebc_release, .Lfunc_end30-ebc_release

	.p2align	2
	.type	_copy_to_user,@function
_copy_to_user:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	//APP
	mrs	x8, SP_EL0
	//NO_APP
	ldrb	w9, [x8, #70]
	mov	x29, sp
	tbnz	w9, #5, .LBB31_2
	ldr	x10, [x8]
	mov	x9, x0
	tbz	w10, #26, .LBB31_3
.LBB31_2:
	lsl	x9, x0, #8
	and	x9, x0, x9, asr #8
.LBB31_3:
	mov	x10, #549755813888
	cmp	x2, x10
	b.hi	.LBB31_19
	sub	x10, x10, x2
	cmp	x10, x9
	b.lo	.LBB31_19
	//APP
.Ltmp76:
	b	.Ltmp75
.Ltmp77:
	.section	.altinstructions,"a",@progbits
.Ltmp78:
	.word	.Ltmp76-.Ltmp78
.Ltmp79:
	.word	alt_cb_patch_nops-.Ltmp79
	.hword	32769
	.byte	.Ltmp77-.Ltmp76
	.byte	.Ltmp80-.Ltmp81
	.text

.Ltmp81:
.Ltmp80:

	//NO_APP
	//APP
.Ltmp83:
	nop
.Ltmp84:
	.section	.altinstructions,"a",@progbits
.Ltmp85:
	.word	.Ltmp83-.Ltmp85
.Ltmp87:
	.word	.Ltmp86-.Ltmp87
	.hword	29
	.byte	.Ltmp84-.Ltmp83
	.byte	.Ltmp88-.Ltmp86
	.text

	.text	1
.Ltmp86:
	b	.Ltmp82
.Ltmp88:
.Ltmp89:
.org (.Ltmp89-(.Ltmp88-.Ltmp86))+(.Ltmp84-.Ltmp83), 0
.Ltmp90:
.org (.Ltmp90-(.Ltmp84-.Ltmp83))+(.Ltmp88-.Ltmp86), 0
	.text


	//NO_APP
.LBB31_7:
	//APP
.Ltmp91:
	mrs	x9, DAIF
.Ltmp92:
	.section	.altinstructions,"a",@progbits
.Ltmp93:
	.word	.Ltmp91-.Ltmp93
.Ltmp95:
	.word	.Ltmp94-.Ltmp95
	.hword	24
	.byte	.Ltmp92-.Ltmp91
	.byte	.Ltmp96-.Ltmp94
	.text

	.text	1
.Ltmp94:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5384609


.Ltmp96:
.Ltmp97:
.org (.Ltmp97-(.Ltmp96-.Ltmp94))+(.Ltmp92-.Ltmp91), 0
.Ltmp98:
.org (.Ltmp98-(.Ltmp92-.Ltmp91))+(.Ltmp96-.Ltmp94), 0
	.text


	//NO_APP
	//APP
.Ltmp99:
	and	w10, w9, #0x80
.Ltmp100:
	.section	.altinstructions,"a",@progbits
.Ltmp101:
	.word	.Ltmp99-.Ltmp101
.Ltmp103:
	.word	.Ltmp102-.Ltmp103
	.hword	24
	.byte	.Ltmp100-.Ltmp99
	.byte	.Ltmp104-.Ltmp102
	.text

	.text	1
.Ltmp102:
	eor	w10, w9, #0xe0
.Ltmp104:
.Ltmp105:
.org (.Ltmp105-(.Ltmp104-.Ltmp102))+(.Ltmp100-.Ltmp99), 0
.Ltmp106:
.org (.Ltmp106-(.Ltmp100-.Ltmp99))+(.Ltmp104-.Ltmp102), 0
	.text


	//NO_APP
	cbnz	w10, .LBB31_11
	//APP
.Ltmp108:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp109:
	.word	.Ltmp108-.Ltmp109
.Ltmp110:
	.word	.Ltmp107-.Ltmp110
.Ltmp111:
	.xword	gic_nonsecure_priorities-.Ltmp111
	.text


	//NO_APP
	mov	w10, #96
.LBB31_10:
	//APP
.Ltmp112:
	msr	DAIFSet, #3	// arch_local_irq_disable
.Ltmp113:
	.section	.altinstructions,"a",@progbits
.Ltmp114:
	.word	.Ltmp112-.Ltmp114
.Ltmp116:
	.word	.Ltmp115-.Ltmp116
	.hword	24
	.byte	.Ltmp113-.Ltmp112
	.byte	.Ltmp117-.Ltmp115
	.text

	.text	1
.Ltmp115:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd518460a


.Ltmp117:
.Ltmp118:
.org (.Ltmp118-(.Ltmp117-.Ltmp115))+(.Ltmp113-.Ltmp112), 0
.Ltmp119:
.org (.Ltmp119-(.Ltmp113-.Ltmp112))+(.Ltmp117-.Ltmp115), 0
	.text


	//NO_APP
.LBB31_11:
	ldr	x8, [x8, #8]
	//APP
	mrs	x10, TTBR1_EL1
	//NO_APP
	mov	x11, x8
	bfxil	x11, x10, #0, #48
	//APP
	msr	TTBR1_EL1, x11
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
	msr	TTBR0_EL1, x8
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
.Ltmp120:
	msr	DAIF, x9
.Ltmp121:
	.section	.altinstructions,"a",@progbits
.Ltmp122:
	.word	.Ltmp120-.Ltmp122
.Ltmp124:
	.word	.Ltmp123-.Ltmp124
	.hword	24
	.byte	.Ltmp121-.Ltmp120
	.byte	.Ltmp125-.Ltmp123
	.text

	.text	1
.Ltmp123:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5184609


.Ltmp125:
.Ltmp126:
.org (.Ltmp126-(.Ltmp125-.Ltmp123))+(.Ltmp121-.Ltmp120), 0
.Ltmp127:
.org (.Ltmp127-(.Ltmp121-.Ltmp120))+(.Ltmp125-.Ltmp123), 0
	.text


	//NO_APP
	//APP
.Ltmp129:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp130:
	.word	.Ltmp129-.Ltmp130
.Ltmp131:
	.word	.Ltmp128-.Ltmp131
.Ltmp132:
	.xword	gic_pmr_sync-.Ltmp132
	.text


	//NO_APP
.Ltmp82:
.LBB31_12:
	//APP
	and	x0, x0, #0xff7fffffffffffff

	//NO_APP
	bl	__arch_copy_to_user
	mov	x2, x0
	//APP
.Ltmp134:
	b	.Ltmp133
.Ltmp135:
	.section	.altinstructions,"a",@progbits
.Ltmp136:
	.word	.Ltmp134-.Ltmp136
.Ltmp137:
	.word	alt_cb_patch_nops-.Ltmp137
	.hword	32769
	.byte	.Ltmp135-.Ltmp134
	.byte	.Ltmp138-.Ltmp139
	.text

.Ltmp139:
.Ltmp138:

	//NO_APP
	//APP
.Ltmp141:
	nop
.Ltmp142:
	.section	.altinstructions,"a",@progbits
.Ltmp143:
	.word	.Ltmp141-.Ltmp143
.Ltmp145:
	.word	.Ltmp144-.Ltmp145
	.hword	29
	.byte	.Ltmp142-.Ltmp141
	.byte	.Ltmp146-.Ltmp144
	.text

	.text	1
.Ltmp144:
	b	.Ltmp140
.Ltmp146:
.Ltmp147:
.org (.Ltmp147-(.Ltmp146-.Ltmp144))+(.Ltmp142-.Ltmp141), 0
.Ltmp148:
.org (.Ltmp148-(.Ltmp142-.Ltmp141))+(.Ltmp146-.Ltmp144), 0
	.text


	//NO_APP
.LBB31_14:
	//APP
.Ltmp149:
	mrs	x8, DAIF
.Ltmp150:
	.section	.altinstructions,"a",@progbits
.Ltmp151:
	.word	.Ltmp149-.Ltmp151
.Ltmp153:
	.word	.Ltmp152-.Ltmp153
	.hword	24
	.byte	.Ltmp150-.Ltmp149
	.byte	.Ltmp154-.Ltmp152
	.text

	.text	1
.Ltmp152:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5384608


.Ltmp154:
.Ltmp155:
.org (.Ltmp155-(.Ltmp154-.Ltmp152))+(.Ltmp150-.Ltmp149), 0
.Ltmp156:
.org (.Ltmp156-(.Ltmp150-.Ltmp149))+(.Ltmp154-.Ltmp152), 0
	.text


	//NO_APP
	//APP
.Ltmp157:
	and	w9, w8, #0x80
.Ltmp158:
	.section	.altinstructions,"a",@progbits
.Ltmp159:
	.word	.Ltmp157-.Ltmp159
.Ltmp161:
	.word	.Ltmp160-.Ltmp161
	.hword	24
	.byte	.Ltmp158-.Ltmp157
	.byte	.Ltmp162-.Ltmp160
	.text

	.text	1
.Ltmp160:
	eor	w9, w8, #0xe0
.Ltmp162:
.Ltmp163:
.org (.Ltmp163-(.Ltmp162-.Ltmp160))+(.Ltmp158-.Ltmp157), 0
.Ltmp164:
.org (.Ltmp164-(.Ltmp158-.Ltmp157))+(.Ltmp162-.Ltmp160), 0
	.text


	//NO_APP
	cbnz	w9, .LBB31_18
	//APP
.Ltmp166:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp167:
	.word	.Ltmp166-.Ltmp167
.Ltmp168:
	.word	.Ltmp165-.Ltmp168
.Ltmp169:
	.xword	gic_nonsecure_priorities-.Ltmp169
	.text


	//NO_APP
	mov	w9, #96
.LBB31_17:
	//APP
.Ltmp170:
	msr	DAIFSet, #3	// arch_local_irq_disable
.Ltmp171:
	.section	.altinstructions,"a",@progbits
.Ltmp172:
	.word	.Ltmp170-.Ltmp172
.Ltmp174:
	.word	.Ltmp173-.Ltmp174
	.hword	24
	.byte	.Ltmp171-.Ltmp170
	.byte	.Ltmp175-.Ltmp173
	.text

	.text	1
.Ltmp173:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5184609


.Ltmp175:
.Ltmp176:
.org (.Ltmp176-(.Ltmp175-.Ltmp173))+(.Ltmp171-.Ltmp170), 0
.Ltmp177:
.org (.Ltmp177-(.Ltmp171-.Ltmp170))+(.Ltmp175-.Ltmp173), 0
	.text


	//NO_APP
.LBB31_18:
	//APP
	mrs	x9, TTBR1_EL1
	//NO_APP
	and	x9, x9, #0xffffffffffff
	sub	x10, x9, #1, lsl #12
	//APP
	msr	TTBR0_EL1, x10
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
	msr	TTBR1_EL1, x9
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
.Ltmp178:
	msr	DAIF, x8
.Ltmp179:
	.section	.altinstructions,"a",@progbits
.Ltmp180:
	.word	.Ltmp178-.Ltmp180
.Ltmp182:
	.word	.Ltmp181-.Ltmp182
	.hword	24
	.byte	.Ltmp179-.Ltmp178
	.byte	.Ltmp183-.Ltmp181
	.text

	.text	1
.Ltmp181:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5184608


.Ltmp183:
.Ltmp184:
.org (.Ltmp184-(.Ltmp183-.Ltmp181))+(.Ltmp179-.Ltmp178), 0
.Ltmp185:
.org (.Ltmp185-(.Ltmp179-.Ltmp178))+(.Ltmp183-.Ltmp181), 0
	.text


	//NO_APP
	//APP
.Ltmp187:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp188:
	.word	.Ltmp187-.Ltmp188
.Ltmp189:
	.word	.Ltmp186-.Ltmp189
.Ltmp190:
	.xword	gic_pmr_sync-.Ltmp190
	.text


	//NO_APP
.Ltmp140:
.LBB31_19:
	mov	x0, x2
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Ltmp75:
.LBB31_20:
	adrp	x9, cpu_hwcaps
	ldr	x9, [x9, :lo12:cpu_hwcaps]
	tbnz	w9, #29, .LBB31_12
	b	.LBB31_7
.Ltmp128:
.LBB31_21:
	//APP
	dsb	sy
	//NO_APP
	b	.LBB31_12
.Ltmp133:
.LBB31_22:
	adrp	x8, cpu_hwcaps
	ldr	x8, [x8, :lo12:cpu_hwcaps]
	tbnz	w8, #29, .LBB31_19
	b	.LBB31_14
.Ltmp186:
.LBB31_23:
	//APP
	dsb	sy
	//NO_APP
	b	.LBB31_19
.Ltmp107:
.LBB31_24:
	mov	w10, #160
	b	.LBB31_10
.Ltmp165:
.LBB31_25:
	mov	w9, #160
	b	.LBB31_17
.Lfunc_end31:
	.size	_copy_to_user, .Lfunc_end31-_copy_to_user

	.p2align	2
	.type	_copy_from_user,@function
_copy_from_user:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	stp	x20, x19, [sp, #32]
	mov	x19, x2
	//APP
	mrs	x8, SP_EL0
	//NO_APP
	ldrb	w9, [x8, #70]
	mov	x20, x0
	str	x21, [sp, #16]
	mov	x29, sp
	tbnz	w9, #5, .LBB32_2
	ldr	x10, [x8]
	mov	x9, x1
	tbz	w10, #26, .LBB32_3
.LBB32_2:
	lsl	x9, x1, #8
	and	x9, x1, x9, asr #8
.LBB32_3:
	mov	x21, x19
	mov	x10, #549755813888
	cmp	x19, x10
	b.hi	.LBB32_19
	mov	x21, x19
	sub	x10, x10, x19
	cmp	x10, x9
	b.lo	.LBB32_19
	//APP
.Ltmp192:
	b	.Ltmp191
.Ltmp193:
	.section	.altinstructions,"a",@progbits
.Ltmp194:
	.word	.Ltmp192-.Ltmp194
.Ltmp195:
	.word	alt_cb_patch_nops-.Ltmp195
	.hword	32769
	.byte	.Ltmp193-.Ltmp192
	.byte	.Ltmp196-.Ltmp197
	.text

.Ltmp197:
.Ltmp196:

	//NO_APP
	//APP
.Ltmp199:
	nop
.Ltmp200:
	.section	.altinstructions,"a",@progbits
.Ltmp201:
	.word	.Ltmp199-.Ltmp201
.Ltmp203:
	.word	.Ltmp202-.Ltmp203
	.hword	29
	.byte	.Ltmp200-.Ltmp199
	.byte	.Ltmp204-.Ltmp202
	.text

	.text	1
.Ltmp202:
	b	.Ltmp198
.Ltmp204:
.Ltmp205:
.org (.Ltmp205-(.Ltmp204-.Ltmp202))+(.Ltmp200-.Ltmp199), 0
.Ltmp206:
.org (.Ltmp206-(.Ltmp200-.Ltmp199))+(.Ltmp204-.Ltmp202), 0
	.text


	//NO_APP
.LBB32_7:
	//APP
.Ltmp207:
	mrs	x9, DAIF
.Ltmp208:
	.section	.altinstructions,"a",@progbits
.Ltmp209:
	.word	.Ltmp207-.Ltmp209
.Ltmp211:
	.word	.Ltmp210-.Ltmp211
	.hword	24
	.byte	.Ltmp208-.Ltmp207
	.byte	.Ltmp212-.Ltmp210
	.text

	.text	1
.Ltmp210:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5384609


.Ltmp212:
.Ltmp213:
.org (.Ltmp213-(.Ltmp212-.Ltmp210))+(.Ltmp208-.Ltmp207), 0
.Ltmp214:
.org (.Ltmp214-(.Ltmp208-.Ltmp207))+(.Ltmp212-.Ltmp210), 0
	.text


	//NO_APP
	//APP
.Ltmp215:
	and	w10, w9, #0x80
.Ltmp216:
	.section	.altinstructions,"a",@progbits
.Ltmp217:
	.word	.Ltmp215-.Ltmp217
.Ltmp219:
	.word	.Ltmp218-.Ltmp219
	.hword	24
	.byte	.Ltmp216-.Ltmp215
	.byte	.Ltmp220-.Ltmp218
	.text

	.text	1
.Ltmp218:
	eor	w10, w9, #0xe0
.Ltmp220:
.Ltmp221:
.org (.Ltmp221-(.Ltmp220-.Ltmp218))+(.Ltmp216-.Ltmp215), 0
.Ltmp222:
.org (.Ltmp222-(.Ltmp216-.Ltmp215))+(.Ltmp220-.Ltmp218), 0
	.text


	//NO_APP
	cbnz	w10, .LBB32_11
	//APP
.Ltmp224:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp225:
	.word	.Ltmp224-.Ltmp225
.Ltmp226:
	.word	.Ltmp223-.Ltmp226
.Ltmp227:
	.xword	gic_nonsecure_priorities-.Ltmp227
	.text


	//NO_APP
	mov	w10, #96
.LBB32_10:
	//APP
.Ltmp228:
	msr	DAIFSet, #3	// arch_local_irq_disable
.Ltmp229:
	.section	.altinstructions,"a",@progbits
.Ltmp230:
	.word	.Ltmp228-.Ltmp230
.Ltmp232:
	.word	.Ltmp231-.Ltmp232
	.hword	24
	.byte	.Ltmp229-.Ltmp228
	.byte	.Ltmp233-.Ltmp231
	.text

	.text	1
.Ltmp231:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd518460a


.Ltmp233:
.Ltmp234:
.org (.Ltmp234-(.Ltmp233-.Ltmp231))+(.Ltmp229-.Ltmp228), 0
.Ltmp235:
.org (.Ltmp235-(.Ltmp229-.Ltmp228))+(.Ltmp233-.Ltmp231), 0
	.text


	//NO_APP
.LBB32_11:
	ldr	x8, [x8, #8]
	//APP
	mrs	x10, TTBR1_EL1
	//NO_APP
	mov	x11, x8
	bfxil	x11, x10, #0, #48
	//APP
	msr	TTBR1_EL1, x11
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
	msr	TTBR0_EL1, x8
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
.Ltmp236:
	msr	DAIF, x9
.Ltmp237:
	.section	.altinstructions,"a",@progbits
.Ltmp238:
	.word	.Ltmp236-.Ltmp238
.Ltmp240:
	.word	.Ltmp239-.Ltmp240
	.hword	24
	.byte	.Ltmp237-.Ltmp236
	.byte	.Ltmp241-.Ltmp239
	.text

	.text	1
.Ltmp239:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5184609


.Ltmp241:
.Ltmp242:
.org (.Ltmp242-(.Ltmp241-.Ltmp239))+(.Ltmp237-.Ltmp236), 0
.Ltmp243:
.org (.Ltmp243-(.Ltmp237-.Ltmp236))+(.Ltmp241-.Ltmp239), 0
	.text


	//NO_APP
	//APP
.Ltmp245:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp246:
	.word	.Ltmp245-.Ltmp246
.Ltmp247:
	.word	.Ltmp244-.Ltmp247
.Ltmp248:
	.xword	gic_pmr_sync-.Ltmp248
	.text


	//NO_APP
.Ltmp198:
.LBB32_12:
	//APP
	and	x1, x1, #0xff7fffffffffffff

	//NO_APP
	mov	x0, x20
	mov	x2, x19
	bl	__arch_copy_from_user
	mov	x21, x0
	//APP
.Ltmp250:
	b	.Ltmp249
.Ltmp251:
	.section	.altinstructions,"a",@progbits
.Ltmp252:
	.word	.Ltmp250-.Ltmp252
.Ltmp253:
	.word	alt_cb_patch_nops-.Ltmp253
	.hword	32769
	.byte	.Ltmp251-.Ltmp250
	.byte	.Ltmp254-.Ltmp255
	.text

.Ltmp255:
.Ltmp254:

	//NO_APP
	//APP
.Ltmp257:
	nop
.Ltmp258:
	.section	.altinstructions,"a",@progbits
.Ltmp259:
	.word	.Ltmp257-.Ltmp259
.Ltmp261:
	.word	.Ltmp260-.Ltmp261
	.hword	29
	.byte	.Ltmp258-.Ltmp257
	.byte	.Ltmp262-.Ltmp260
	.text

	.text	1
.Ltmp260:
	b	.Ltmp256
.Ltmp262:
.Ltmp263:
.org (.Ltmp263-(.Ltmp262-.Ltmp260))+(.Ltmp258-.Ltmp257), 0
.Ltmp264:
.org (.Ltmp264-(.Ltmp258-.Ltmp257))+(.Ltmp262-.Ltmp260), 0
	.text


	//NO_APP
.LBB32_14:
	//APP
.Ltmp265:
	mrs	x8, DAIF
.Ltmp266:
	.section	.altinstructions,"a",@progbits
.Ltmp267:
	.word	.Ltmp265-.Ltmp267
.Ltmp269:
	.word	.Ltmp268-.Ltmp269
	.hword	24
	.byte	.Ltmp266-.Ltmp265
	.byte	.Ltmp270-.Ltmp268
	.text

	.text	1
.Ltmp268:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5384608


.Ltmp270:
.Ltmp271:
.org (.Ltmp271-(.Ltmp270-.Ltmp268))+(.Ltmp266-.Ltmp265), 0
.Ltmp272:
.org (.Ltmp272-(.Ltmp266-.Ltmp265))+(.Ltmp270-.Ltmp268), 0
	.text


	//NO_APP
	//APP
.Ltmp273:
	and	w9, w8, #0x80
.Ltmp274:
	.section	.altinstructions,"a",@progbits
.Ltmp275:
	.word	.Ltmp273-.Ltmp275
.Ltmp277:
	.word	.Ltmp276-.Ltmp277
	.hword	24
	.byte	.Ltmp274-.Ltmp273
	.byte	.Ltmp278-.Ltmp276
	.text

	.text	1
.Ltmp276:
	eor	w9, w8, #0xe0
.Ltmp278:
.Ltmp279:
.org (.Ltmp279-(.Ltmp278-.Ltmp276))+(.Ltmp274-.Ltmp273), 0
.Ltmp280:
.org (.Ltmp280-(.Ltmp274-.Ltmp273))+(.Ltmp278-.Ltmp276), 0
	.text


	//NO_APP
	cbnz	w9, .LBB32_18
	//APP
.Ltmp282:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp283:
	.word	.Ltmp282-.Ltmp283
.Ltmp284:
	.word	.Ltmp281-.Ltmp284
.Ltmp285:
	.xword	gic_nonsecure_priorities-.Ltmp285
	.text


	//NO_APP
	mov	w9, #96
.LBB32_17:
	//APP
.Ltmp286:
	msr	DAIFSet, #3	// arch_local_irq_disable
.Ltmp287:
	.section	.altinstructions,"a",@progbits
.Ltmp288:
	.word	.Ltmp286-.Ltmp288
.Ltmp290:
	.word	.Ltmp289-.Ltmp290
	.hword	24
	.byte	.Ltmp287-.Ltmp286
	.byte	.Ltmp291-.Ltmp289
	.text

	.text	1
.Ltmp289:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5184609


.Ltmp291:
.Ltmp292:
.org (.Ltmp292-(.Ltmp291-.Ltmp289))+(.Ltmp287-.Ltmp286), 0
.Ltmp293:
.org (.Ltmp293-(.Ltmp287-.Ltmp286))+(.Ltmp291-.Ltmp289), 0
	.text


	//NO_APP
.LBB32_18:
	//APP
	mrs	x9, TTBR1_EL1
	//NO_APP
	and	x9, x9, #0xffffffffffff
	sub	x10, x9, #1, lsl #12
	//APP
	msr	TTBR0_EL1, x10
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
	msr	TTBR1_EL1, x9
	//NO_APP
	//APP
	isb
	//NO_APP
	//APP
.Ltmp294:
	msr	DAIF, x8
.Ltmp295:
	.section	.altinstructions,"a",@progbits
.Ltmp296:
	.word	.Ltmp294-.Ltmp296
.Ltmp298:
	.word	.Ltmp297-.Ltmp298
	.hword	24
	.byte	.Ltmp295-.Ltmp294
	.byte	.Ltmp299-.Ltmp297
	.text

	.text	1
.Ltmp297:
.set .L__gpr_num_x0, 0
.set .L__gpr_num_w0, 0
.set .L__gpr_num_x1, 1
.set .L__gpr_num_w1, 1
.set .L__gpr_num_x2, 2
.set .L__gpr_num_w2, 2
.set .L__gpr_num_x3, 3
.set .L__gpr_num_w3, 3
.set .L__gpr_num_x4, 4
.set .L__gpr_num_w4, 4
.set .L__gpr_num_x5, 5
.set .L__gpr_num_w5, 5
.set .L__gpr_num_x6, 6
.set .L__gpr_num_w6, 6
.set .L__gpr_num_x7, 7
.set .L__gpr_num_w7, 7
.set .L__gpr_num_x8, 8
.set .L__gpr_num_w8, 8
.set .L__gpr_num_x9, 9
.set .L__gpr_num_w9, 9
.set .L__gpr_num_x10, 10
.set .L__gpr_num_w10, 10
.set .L__gpr_num_x11, 11
.set .L__gpr_num_w11, 11
.set .L__gpr_num_x12, 12
.set .L__gpr_num_w12, 12
.set .L__gpr_num_x13, 13
.set .L__gpr_num_w13, 13
.set .L__gpr_num_x14, 14
.set .L__gpr_num_w14, 14
.set .L__gpr_num_x15, 15
.set .L__gpr_num_w15, 15
.set .L__gpr_num_x16, 16
.set .L__gpr_num_w16, 16
.set .L__gpr_num_x17, 17
.set .L__gpr_num_w17, 17
.set .L__gpr_num_x18, 18
.set .L__gpr_num_w18, 18
.set .L__gpr_num_x19, 19
.set .L__gpr_num_w19, 19
.set .L__gpr_num_x20, 20
.set .L__gpr_num_w20, 20
.set .L__gpr_num_x21, 21
.set .L__gpr_num_w21, 21
.set .L__gpr_num_x22, 22
.set .L__gpr_num_w22, 22
.set .L__gpr_num_x23, 23
.set .L__gpr_num_w23, 23
.set .L__gpr_num_x24, 24
.set .L__gpr_num_w24, 24
.set .L__gpr_num_x25, 25
.set .L__gpr_num_w25, 25
.set .L__gpr_num_x26, 26
.set .L__gpr_num_w26, 26
.set .L__gpr_num_x27, 27
.set .L__gpr_num_w27, 27
.set .L__gpr_num_x28, 28
.set .L__gpr_num_w28, 28
.set .L__gpr_num_x29, 29
.set .L__gpr_num_w29, 29
.set .L__gpr_num_x30, 30
.set .L__gpr_num_w30, 30

.set .L__gpr_num_xzr, 31
.set .L__gpr_num_wzr, 31

	.inst	0xd5184608


.Ltmp299:
.Ltmp300:
.org (.Ltmp300-(.Ltmp299-.Ltmp297))+(.Ltmp295-.Ltmp294), 0
.Ltmp301:
.org (.Ltmp301-(.Ltmp295-.Ltmp294))+(.Ltmp299-.Ltmp297), 0
	.text


	//NO_APP
	//APP
.Ltmp303:
	nop
	.section	__jump_table,"aw",@progbits
	.p2align	3
.Ltmp304:
	.word	.Ltmp303-.Ltmp304
.Ltmp305:
	.word	.Ltmp302-.Ltmp305
.Ltmp306:
	.xword	gic_pmr_sync-.Ltmp306
	.text


	//NO_APP
.Ltmp256:
.LBB32_19:
	cbnz	x21, .LBB32_21
.LBB32_20:
	ldp	x20, x19, [sp, #32]
	mov	x0, x21
	ldr	x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.LBB32_21:
	sub	x8, x19, x21
	mov	w1, wzr
	add	x0, x20, x8
	mov	x2, x21
	bl	memset
	b	.LBB32_20
.Ltmp191:
.LBB32_22:
	adrp	x9, cpu_hwcaps
	ldr	x9, [x9, :lo12:cpu_hwcaps]
	tbnz	w9, #29, .LBB32_12
	b	.LBB32_7
.Ltmp244:
.LBB32_23:
	//APP
	dsb	sy
	//NO_APP
	b	.LBB32_12
.Ltmp249:
.LBB32_24:
	adrp	x8, cpu_hwcaps
	ldr	x8, [x8, :lo12:cpu_hwcaps]
	tbnz	w8, #29, .LBB32_19
	b	.LBB32_14
.Ltmp302:
.LBB32_25:
	//APP
	dsb	sy
	//NO_APP
	b	.LBB32_19
.Ltmp223:
.LBB32_26:
	mov	w10, #160
	b	.LBB32_10
.Ltmp281:
.LBB32_27:
	mov	w9, #160
	b	.LBB32_17
.Lfunc_end32:
	.size	_copy_from_user, .Lfunc_end32-_copy_from_user

	.p2align	2
	.type	waveform_llseek,@function
waveform_llseek:
	adrp	x8, global_ebc
	ldr	x8, [x8, :lo12:global_ebc]
	cbz	w2, .LBB33_6
	cmp	w2, #2
	b.eq	.LBB33_4
	cmp	w2, #1
	b.ne	.LBB33_8
	ldr	x9, [x0, #104]
	b	.LBB33_5
.LBB33_4:
	ldrsw	x9, [x8, #1792]
.LBB33_5:
	add	x1, x9, x1
.LBB33_6:
	tbnz	x1, #63, .LBB33_8
	ldrsw	x8, [x8, #1792]
	cmp	x1, x8
	b.le	.LBB33_9
.LBB33_8:
	mov	x0, #-22
	ret
.LBB33_9:
	str	x1, [x0, #104]
	mov	x0, x1
	ret
.Lfunc_end33:
	.size	waveform_llseek, .Lfunc_end33-waveform_llseek

	.p2align	2
	.type	waveform_read,@function
waveform_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	adrp	x9, global_ebc
	ldr	x8, [x3]
	stp	x22, x21, [sp, #16]
	mov	x29, sp
	stp	x20, x19, [sp, #32]
	ldr	x9, [x9, :lo12:global_ebc]
	ldrsw	x10, [x9, #1792]
	cmp	x8, x10
	b.ge	.LBB34_4
	add	x11, x8, x2
	sub	x12, x10, x8
	cmp	x11, x10
	csel	x19, x12, x2, hi
	lsr	x10, x19, #31
	cbnz	x10, .LBB34_7
	ldr	x9, [x9, #1856]
	mov	x21, x1
	mov	x1, x19
	mov	w2, #1
	mov	x20, x3
	add	x22, x9, x8
	mov	x0, x22
	bl	__check_object_size
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_copy_to_user
	cbz	x0, .LBB34_5
	mov	x19, #-14
	b	.LBB34_6
.LBB34_4:
	mov	x19, xzr
	b	.LBB34_6
.LBB34_5:
	ldr	x8, [x20]
	add	x8, x8, x19
	str	x8, [x20]
.LBB34_6:
	mov	x0, x19
	ldp	x20, x19, [sp, #32]
	ldp	x22, x21, [sp, #16]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.LBB34_7:
	mov	x19, #-14
	//APP
	.section	__bug_table,"aw",@progbits
	.p2align	2
.Ltmp307:
.Ltmp309:
	.word	.Ltmp308-.Ltmp309
	.section	.rodata.str,"aMS",@progbits,1
.Ltmp310:
	.ascii	"include/linux/thread_info.h"
	.byte	0
	.section	__bug_table,"aw",@progbits
.Ltmp311:
	.word	.Ltmp310-.Ltmp311
	.hword	233
	.hword	2307
	.p2align	2
	.text
.Ltmp308:
	brk	#0x800
	//NO_APP
	b	.LBB34_6
.Lfunc_end34:
	.size	waveform_read, .Lfunc_end34-waveform_read

	.p2align	2
	.type	waveform_write,@function
waveform_write:
	sub	sp, sp, #112
	str	x30, [x18], #8
	stp	x29, x30, [sp, #48]
	add	x29, sp, #48
	stp	x24, x23, [sp, #64]
	adrp	x9, global_ebc
	stp	x22, x21, [sp, #80]
	stp	x20, x19, [sp, #96]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	stur	x8, [x29, #-8]
	ldr	x23, [x9, :lo12:global_ebc]
	ldr	x8, [x3]
	ldr	w10, [x23, #2100]
	ldrsw	x9, [x23, #1792]
	cmp	w10, #0
	cset	w24, eq
	cmp	x8, x9
	b.ge	.LBB35_4
	add	x10, x8, x2
	sub	x11, x9, x8
	cmp	x10, x9
	csel	x19, x11, x2, hi
	lsr	x9, x19, #31
	cbnz	x9, .LBB35_8
	ldr	x9, [x23, #1856]
	mov	x21, x1
	mov	x1, x19
	mov	w2, wzr
	mov	x20, x3
	add	x22, x9, x8
	mov	x0, x22
	bl	__check_object_size
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	bl	_copy_from_user
	cbz	x0, .LBB35_5
	mov	x19, #-14
	b	.LBB35_6
.LBB35_4:
	mov	x19, #-28
	b	.LBB35_6
.LBB35_5:
	ldr	x8, [x20]
	add	x8, x8, x19
	str	x8, [x20]
	ldr	x0, [x23, #1856]
	bl	epd_lut_from_mem_init
	mov	x8, #32
	add	x0, x23, #1800
	movk	x8, #1, lsl #32
	add	x3, sp, #8
	mov	w1, #3
	mov	w2, #30
	stp	wzr, w24, [sp, #24]
	stp	x8, xzr, [sp, #8]
	str	wzr, [sp, #32]
	bl	epd_lut_get
.LBB35_6:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB35_9
	mov	x0, x19
	ldp	x20, x19, [sp, #96]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x29, x30, [sp, #48]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #112
	ret
.LBB35_8:
	mov	x19, #-14
	//APP
	.section	__bug_table,"aw",@progbits
	.p2align	2
.Ltmp312:
.Ltmp314:
	.word	.Ltmp313-.Ltmp314
	.section	.rodata.str,"aMS",@progbits,1
.Ltmp315:
	.ascii	"include/linux/thread_info.h"
	.byte	0
	.section	__bug_table,"aw",@progbits
.Ltmp316:
	.word	.Ltmp315-.Ltmp316
	.hword	233
	.hword	2307
	.p2align	2
	.text
.Ltmp313:
	brk	#0x800
	//NO_APP
	b	.LBB35_6
.LBB35_9:
	bl	__stack_chk_fail
.Lfunc_end35:
	.size	waveform_write, .Lfunc_end35-waveform_write

	.p2align	2
	.type	waveform_mmap,@function
waveform_mmap:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	adrp	x8, global_ebc
	ldr	x9, [x1, #16]
	str	x21, [sp, #16]
	mov	x29, sp
	stp	x20, x19, [sp, #32]
	mov	x19, x1
	ldr	x8, [x8, :lo12:global_ebc]
	ldr	w21, [x9, #152]
	ldr	w9, [x1, #40]
	ldr	x20, [x8, #1784]
	cmp	w9, w21
	b.eq	.LBB36_2
	ldr	x0, [x19, #48]
	bl	down_write
	str	w21, [x19, #40]
	ldr	x0, [x19, #48]
	bl	up_write
.LBB36_2:
	ldp	x4, x8, [x19, #24]
	mov	w10, #16384
	lsr	x2, x20, #12
	ldp	x1, x9, [x19]
	movk	w10, #1028, lsl #16
	mov	x0, x19
	orr	x8, x8, x10
	sub	x3, x9, x1
	str	x8, [x19, #32]
	bl	remap_pfn_range
	ldp	x20, x19, [sp, #32]
	mov	w8, #-11
	cmp	w0, #0
	ldr	x21, [sp, #16]
	csel	w0, wzr, w8, eq
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end36:
	.size	waveform_mmap, .Lfunc_end36-waveform_mmap

	.p2align	2
	.type	waveform_open,@function
waveform_open:
	mov	w0, wzr
	str	xzr, [x1, #104]
	ret
.Lfunc_end37:
	.size	waveform_open, .Lfunc_end37-waveform_open

	.p2align	2
	.type	transition_lut_llseek,@function
transition_lut_llseek:
	adrp	x8, global_ebc
	ldr	x8, [x8, :lo12:global_ebc]
	cbz	w2, .LBB38_6
	cmp	w2, #2
	b.eq	.LBB38_4
	cmp	w2, #1
	b.ne	.LBB38_8
	add	x9, x0, #104
	b	.LBB38_5
.LBB38_4:
	add	x9, x8, #1200
.LBB38_5:
	ldr	x9, [x9]
	add	x1, x9, x1
.LBB38_6:
	tbnz	x1, #63, .LBB38_8
	ldr	x8, [x8, #1200]
	cmp	x1, x8
	b.ls	.LBB38_9
.LBB38_8:
	mov	x0, #-22
	ret
.LBB38_9:
	str	x1, [x0, #104]
	mov	x0, x1
	ret
.Lfunc_end38:
	.size	transition_lut_llseek, .Lfunc_end38-transition_lut_llseek

	.p2align	2
	.type	transition_lut_read,@function
transition_lut_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	adrp	x9, global_ebc
	mov	x8, x2
	mov	x2, x1
	mov	x1, x3
	mov	x3, x8
	mov	w4, #1
	ldr	x9, [x9, :lo12:global_ebc]
	mov	x29, sp
	add	x0, x9, #1184
	bl	transition_copy_data
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end39:
	.size	transition_lut_read, .Lfunc_end39-transition_lut_read

	.p2align	2
	.type	transition_lut_write,@function
transition_lut_write:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	adrp	x9, global_ebc
	str	x19, [sp, #16]
	mov	x8, x2
	mov	x2, x1
	mov	x1, x3
	mov	x3, x8
	ldr	x19, [x9, :lo12:global_ebc]
	mov	w4, wzr
	mov	x29, sp
	add	x0, x19, #1184
	bl	transition_copy_data
	cmp	x0, #1
	b.lt	.LBB40_2
	mov	w8, #34988
	mov	w9, #1
	strb	w9, [x19, x8]
.LBB40_2:
	ldr	x19, [sp, #16]
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end40:
	.size	transition_lut_write, .Lfunc_end40-transition_lut_write

	.p2align	2
	.type	transition_lut_mmap,@function
transition_lut_mmap:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	adrp	x9, transition_lut_vm_ops
	ldr	x10, [x1, #16]
	add	x9, x9, :lo12:transition_lut_vm_ops
	adrp	x8, global_ebc
	str	x21, [sp, #16]
	mov	x29, sp
	stp	x20, x19, [sp, #32]
	mov	x19, x1
	str	x9, [x1, #120]
	ldr	w9, [x1, #40]
	ldr	w21, [x10, #152]
	ldr	x20, [x8, :lo12:global_ebc]
	cmp	w9, w21
	b.eq	.LBB41_2
	ldr	x0, [x19, #48]
	bl	down_write
	str	w21, [x19, #40]
	ldr	x0, [x19, #48]
	bl	up_write
.LBB41_2:
	ldr	x8, [x19, #32]
	mov	w9, #335806464
	ldr	x21, [sp, #16]
	mov	w0, wzr
	orr	x8, x8, x9
	add	x9, x20, #1184
	str	x8, [x19, #32]
	str	x9, [x19, #144]
	ldp	x20, x19, [sp, #32]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end41:
	.size	transition_lut_mmap, .Lfunc_end41-transition_lut_mmap

	.p2align	2
	.type	transition_lut_open,@function
transition_lut_open:
	adrp	x8, global_ebc
	ldr	x8, [x8, :lo12:global_ebc]
	ldr	x8, [x8, #1216]
	cmp	x8, #0
	mov	w8, #-19
	csel	w0, w8, wzr, eq
	ret
.Lfunc_end42:
	.size	transition_lut_open, .Lfunc_end42-transition_lut_open

	.p2align	2
	.type	transition_copy_data,@function
transition_copy_data:
	sub	sp, sp, #128
	str	x30, [x18], #8
	stp	x28, x27, [sp, #48]
	ldr	x27, [x1]
	ldr	x8, [x0, #16]
	stp	x29, x30, [sp, #32]
	stp	x26, x25, [sp, #64]
	add	x29, sp, #32
	mov	w26, w4
	stp	x24, x23, [sp, #80]
	subs	x8, x8, x27
	stp	x22, x21, [sp, #96]
	stp	x20, x19, [sp, #112]
	stur	x2, [x29, #-8]
	b.ls	.LBB43_15
	cmp	x8, x3
	ldr	x24, [x0, #48]
	csel	x22, x8, x3, lo
	cbz	x24, .LBB43_16
	ldr	w8, [x24, #8]
	str	x1, [sp]
	cbz	w8, .LBB43_17
	mov	x19, xzr
	mov	x8, xzr
	mov	w21, wzr
	ldr	x23, [x24]
	//APP
	mrs	x28, SP_EL0
	//NO_APP
	stur	w26, [x29, #-12]
	str	x24, [sp, #8]
	b	.LBB43_5
.LBB43_4:
	mov	x0, x23
	add	w21, w21, #1
	bl	sg_next
	ldr	w9, [x24, #8]
	mov	x23, x0
	mov	x8, x20
	cmp	w21, w9
	b.hs	.LBB43_18
.LBB43_5:
	ldr	w9, [x23, #12]
	add	x20, x8, x9
	cmp	x27, x20
	ccmp	x22, x19, #0, lo
	b.ls	.LBB43_4
	ldr	w10, [x23, #8]
	subs	x8, x27, x8
	ldr	x11, [x23]
	csel	x8, xzr, x8, lo
	ldr	w12, [x28, #16]
	sub	x9, x9, x8
	add	x8, x8, x10
	sub	x10, x22, x19
	cmp	x9, x10
	lsl	x11, x11, #6
	add	w12, w12, #1
	and	x11, x11, #0xfffffffffffff000
	csel	x24, x10, x9, hi
	add	x25, x11, x8
	lsr	x8, x24, #31
	str	w12, [x28, #16]
	//APP
	//NO_APP
	ldr	w12, [x28, #2760]
	add	w12, w12, #1
	str	w12, [x28, #2760]
	//APP
	//NO_APP
	tbz	w26, #0, .LBB43_9
	cbnz	x8, .LBB43_20
	ldur	x8, [x29, #-8]
	mov	x0, x25
	mov	x1, x24
	mov	w2, #1
	add	x26, x8, x19
	bl	__check_object_size
	mov	x0, x26
	mov	x1, x25
	mov	x2, x24
	bl	_copy_to_user
	cbz	x0, .LBB43_11
	b	.LBB43_21
.LBB43_9:
	cbnz	x8, .LBB43_23
	ldur	x8, [x29, #-8]
	mov	x0, x25
	mov	x1, x24
	mov	w2, wzr
	add	x26, x8, x19
	bl	__check_object_size
	mov	x0, x25
	mov	x1, x26
	mov	x2, x24
	bl	_copy_from_user
	cbnz	x0, .LBB43_24
.LBB43_11:
	//APP
	//NO_APP
	ldr	w8, [x28, #2760]
	sub	w8, w8, #1
	str	w8, [x28, #2760]
	//APP
	//NO_APP
	ldr	x8, [x28, #16]
	subs	x8, x8, #1
	str	w8, [x28, #16]
	b.eq	.LBB43_14
	ldr	x8, [x28, #16]
	cbz	x8, .LBB43_14
.LBB43_13:
	add	x19, x24, x19
	add	x27, x24, x27
	ldur	w26, [x29, #-12]
	cmp	x19, x22
	ldr	x24, [sp, #8]
	b.lo	.LBB43_4
	b	.LBB43_18
.LBB43_14:
	bl	preempt_schedule
	b	.LBB43_13
.LBB43_15:
	tst	w26, #0x1
	mov	x8, #-28
	csel	x19, xzr, x8, ne
	b	.LBB43_19
.LBB43_16:
	mov	x19, #-28
	b	.LBB43_19
.LBB43_17:
	mov	x19, xzr
.LBB43_18:
	ldr	x8, [sp]
	str	x27, [x8]
.LBB43_19:
	mov	x0, x19
	ldp	x20, x19, [sp, #112]
	ldp	x22, x21, [sp, #96]
	ldp	x24, x23, [sp, #80]
	ldp	x26, x25, [sp, #64]
	ldp	x28, x27, [sp, #48]
	ldp	x29, x30, [sp, #32]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #128
	ret
.LBB43_20:
	//APP
	.section	__bug_table,"aw",@progbits
	.p2align	2
.Ltmp317:
.Ltmp319:
	.word	.Ltmp318-.Ltmp319
	.section	.rodata.str,"aMS",@progbits,1
.Ltmp320:
	.ascii	"include/linux/thread_info.h"
	.byte	0
	.section	__bug_table,"aw",@progbits
.Ltmp321:
	.word	.Ltmp320-.Ltmp321
	.hword	233
	.hword	2307
	.p2align	2
	.text
.Ltmp318:
	brk	#0x800
	//NO_APP
.LBB43_21:
	//APP
	//NO_APP
	ldr	w8, [x28, #2760]
	sub	w8, w8, #1
	str	w8, [x28, #2760]
	//APP
	//NO_APP
	ldr	x8, [x28, #16]
	subs	x8, x8, #1
	str	w8, [x28, #16]
	b.eq	.LBB43_27
	ldr	x8, [x28, #16]
	cbnz	x8, .LBB43_26
	b	.LBB43_27
.LBB43_23:
	//APP
	.section	__bug_table,"aw",@progbits
	.p2align	2
.Ltmp322:
.Ltmp324:
	.word	.Ltmp323-.Ltmp324
	.section	.rodata.str,"aMS",@progbits,1
.Ltmp325:
	.ascii	"include/linux/thread_info.h"
	.byte	0
	.section	__bug_table,"aw",@progbits
.Ltmp326:
	.word	.Ltmp325-.Ltmp326
	.hword	233
	.hword	2307
	.p2align	2
	.text
.Ltmp323:
	brk	#0x800
	//NO_APP
.LBB43_24:
	//APP
	//NO_APP
	ldr	w8, [x28, #2760]
	sub	w8, w8, #1
	str	w8, [x28, #2760]
	//APP
	//NO_APP
	ldr	x8, [x28, #16]
	subs	x8, x8, #1
	str	w8, [x28, #16]
	b.eq	.LBB43_27
	ldr	x8, [x28, #16]
	cbz	x8, .LBB43_27
.LBB43_26:
	mov	x19, #-14
	b	.LBB43_19
.LBB43_27:
	bl	preempt_schedule
	mov	x19, #-14
	b	.LBB43_19
.Lfunc_end43:
	.size	transition_copy_data, .Lfunc_end43-transition_copy_data

	.p2align	2
	.type	transition_lut_vm_fault,@function
transition_lut_vm_fault:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-64]!
	ldr	x8, [x0]
	stp	x20, x19, [sp, #48]
	str	x23, [sp, #16]
	mov	x29, sp
	stp	x22, x21, [sp, #32]
	ldr	x8, [x8, #144]
	ldr	x20, [x8, #48]
	cbz	x20, .LBB44_9
	ldr	w8, [x20, #8]
	cbz	w8, .LBB44_9
	ldr	x9, [x0, #16]
	mov	x19, x0
	mov	x8, xzr
	mov	w21, wzr
	ldr	x0, [x20]
	lsl	x22, x9, #12
	b	.LBB44_4
.LBB44_3:
	add	w21, w21, #1
	bl	sg_next
	ldr	w9, [x20, #8]
	mov	x8, x23
	cmp	w21, w9
	b.hs	.LBB44_9
.LBB44_4:
	ldr	w9, [x0, #12]
	add	x23, x8, x9
	subs	x8, x22, x8
	b.lo	.LBB44_3
	cmp	x22, x23
	b.hs	.LBB44_3
	ldr	x9, [x0]
	lsr	x8, x8, #6
	and	x8, x8, #0x3ffffffffffffc0
	and	x9, x9, #0xfffffffffffffffc
	add	x8, x9, x8
	ldr	x9, [x8, #8]
	sub	x10, x9, #1
	tst	w9, #0x1
	csel	x9, x8, x10, eq
	//APP
.Ltmp328:
	b	.Ltmp327
.Ltmp329:
	.section	.altinstructions,"a",@progbits
.Ltmp330:
	.word	.Ltmp328-.Ltmp330
.Ltmp331:
	.word	alt_cb_patch_nops-.Ltmp331
	.hword	32794
	.byte	.Ltmp329-.Ltmp328
	.byte	.Ltmp332-.Ltmp333
	.text

.Ltmp333:
.Ltmp332:

	//NO_APP
	add	x9, x9, #52
	mov	w10, #1
	//APP
	stadd	w10, [x9]

	//NO_APP
.LBB44_8:
	mov	w0, wzr
	str	x8, [x19, #80]
	b	.LBB44_10
.LBB44_9:
	mov	w0, #2
.LBB44_10:
	ldp	x20, x19, [sp, #48]
	ldp	x22, x21, [sp, #32]
	ldr	x23, [sp, #16]
	ldp	x29, x30, [sp], #64
	ldr	x30, [x18, #-8]!
	ret
.Ltmp327:
.LBB44_11:
	add	x9, x9, #52
	//APP
	// atomic_add
	prfm	pstl1strm, [x9]
.Ltmp334:
	ldxr	w10, [x9]
	add	w10, w10, #1
	stxr	w11, w10, [x9]
	cbnz	w11, .Ltmp334

	//NO_APP
	b	.LBB44_8
.Lfunc_end44:
	.size	transition_lut_vm_fault, .Lfunc_end44-transition_lut_vm_fault

	.p2align	2
	.type	waveform_version_read,@function
waveform_version_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	str	x19, [sp, #16]
	mov	x29, sp
	mov	x19, x2
	bl	epd_lut_get_wf_version
	adrp	x1, .L.str.207
	mov	x2, x0
	add	x1, x1, :lo12:.L.str.207
	mov	x0, x19
	bl	sprintf
	ldr	x19, [sp, #16]
	sxtw	x0, w0
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end45:
	.size	waveform_version_read, .Lfunc_end45-waveform_version_read

	.p2align	2
	.type	pmic_name_read,@function
pmic_name_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	adrp	x8, global_ebc
	adrp	x1, .L.str.207
	mov	x0, x2
	add	x1, x1, :lo12:.L.str.207
	mov	x29, sp
	ldr	x8, [x8, :lo12:global_ebc]
	ldr	x8, [x8, #16]
	add	x2, x8, #8
	bl	sprintf
	sxtw	x0, w0
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end46:
	.size	pmic_name_read, .Lfunc_end46-pmic_name_read

	.p2align	2
	.type	pmic_temp_read,@function
pmic_temp_read:
	sub	sp, sp, #64
	str	x30, [x18], #8
	stp	x29, x30, [sp, #16]
	add	x29, sp, #16
	str	x21, [sp, #32]
	stp	x20, x19, [sp, #48]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	adrp	x20, global_ebc
	mov	x19, x2
	str	x8, [sp, #8]
	ldr	x21, [x20, :lo12:global_ebc]
	str	wzr, [sp, #4]
	bl	ebc_power_on
	ldr	x0, [x21, #16]
	cbz	x0, .LBB47_2
	ldr	x8, [x0, #56]
	add	x1, sp, #4
	blr	x8
	b	.LBB47_3
.LBB47_2:
	ldr	x0, [x21, #104]
	add	x1, sp, #4
	bl	thermal_zone_get_temp
.LBB47_3:
	ldr	x21, [x20, :lo12:global_ebc]
	ldr	x20, [x21, #312]
	bl	ebc_get_power_off_delay
	bl	__msecs_to_jiffies
	mov	x3, x0
	add	x2, x21, #320
	mov	w0, #8
	mov	x1, x20
	bl	queue_delayed_work_on
	adrp	x1, .L.str.237
	ldr	w2, [sp, #4]
	add	x1, x1, :lo12:.L.str.237
	mov	x0, x19
	bl	sprintf
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	b.ne	.LBB47_5
	ldp	x20, x19, [sp, #48]
	sxtw	x0, w0
	ldp	x29, x30, [sp, #16]
	ldr	x21, [sp, #32]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #64
	ret
.LBB47_5:
	bl	__stack_chk_fail
.Lfunc_end47:
	.size	pmic_temp_read, .Lfunc_end47-pmic_temp_read

	.p2align	2
	.type	pmic_vcom_read,@function
pmic_vcom_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	adrp	x8, global_ebc
	str	x19, [sp, #16]
	mov	x19, x2
	mov	x29, sp
	ldr	x8, [x8, :lo12:global_ebc]
	ldr	x0, [x8, #16]
	cbz	x0, .LBB48_2
	ldr	x8, [x0, #64]
	blr	x8
	mov	w2, w0
	b	.LBB48_3
.LBB48_2:
	ldr	x0, [x8, #24]
	bl	regulator_get_voltage
	mov	w8, #19923
	movk	w8, #4194, lsl #16
	smull	x8, w0, w8
	lsr	x9, x8, #63
	asr	x8, x8, #38
	add	w2, w8, w9
.LBB48_3:
	adrp	x1, .L.str.237
	mov	x0, x19
	add	x1, x1, :lo12:.L.str.237
	bl	sprintf
	ldr	x19, [sp, #16]
	sxtw	x0, w0
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end48:
	.size	pmic_vcom_read, .Lfunc_end48-pmic_vcom_read

	.p2align	2
	.type	pmic_vcom_write,@function
pmic_vcom_write:
	sub	sp, sp, #64
	str	x30, [x18], #8
	stp	x29, x30, [sp, #16]
	adrp	x9, global_ebc
	str	x21, [sp, #32]
	mov	w1, wzr
	stp	x20, x19, [sp, #48]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	x20, x2
	add	x2, sp, #4
	mov	x0, x20
	add	x29, sp, #16
	mov	x19, x3
	str	x8, [sp, #8]
	ldr	x21, [x9, :lo12:global_ebc]
	str	wzr, [sp, #4]
	bl	kstrtouint
	cbnz	w0, .LBB49_5
	ldr	x0, [x21, #16]
	cbz	x0, .LBB49_3
	ldr	w1, [sp, #4]
	bl	ebc_pmic_set_vcom
	cbz	w0, .LBB49_7
	b	.LBB49_4
.LBB49_3:
	ldr	x0, [x21, #24]
	ldr	w1, [sp, #4]
	bl	ebc_regulator_set_vcom
	cbz	w0, .LBB49_7
.LBB49_4:
	adrp	x1, .L.str.240
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.240
	bl	_dev_err
	b	.LBB49_6
.LBB49_5:
	adrp	x1, .L.str.239
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.239
	mov	x2, x20
	bl	_dev_err
.LBB49_6:
	mov	x19, #-1
.LBB49_7:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	b.ne	.LBB49_9
	mov	x0, x19
	ldr	x21, [sp, #32]
	ldp	x20, x19, [sp, #48]
	ldp	x29, x30, [sp, #16]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #64
	ret
.LBB49_9:
	bl	__stack_chk_fail
.Lfunc_end49:
	.size	pmic_vcom_write, .Lfunc_end49-pmic_vcom_write

	.p2align	2
	.type	ebc_version_read,@function
ebc_version_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	mov	x0, x2
	adrp	x1, .L.str.207
	adrp	x2, .L.str.2
	add	x1, x1, :lo12:.L.str.207
	add	x2, x2, :lo12:.L.str.2
	mov	x29, sp
	bl	sprintf
	sxtw	x0, w0
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end50:
	.size	ebc_version_read, .Lfunc_end50-ebc_version_read

	.p2align	2
	.type	ebc_state_read,@function
ebc_state_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	str	x21, [sp, #16]
	adrp	x21, global_ebc
	stp	x20, x19, [sp, #32]
	mov	x19, x2
	adrp	x1, .L.str.243
	mov	x0, x19
	ldr	x8, [x21, :lo12:global_ebc]
	add	x1, x1, :lo12:.L.str.243
	mov	x29, sp
	ldr	w2, [x8, #2072]
	bl	sprintf
	mov	w8, #35009
	ldr	x9, [x21, :lo12:global_ebc]
	adrp	x1, .L.str.244
	mov	w20, w0
	add	x0, x19, w0, sxtw
	add	x1, x1, :lo12:.L.str.244
	ldrb	w2, [x9, x8]
	bl	sprintf
	mov	w8, #35008
	ldr	x9, [x21, :lo12:global_ebc]
	add	w20, w0, w20
	adrp	x1, .L.str.245
	add	x1, x1, :lo12:.L.str.245
	ldrb	w2, [x9, x8]
	add	x0, x19, w20, sxtw
	bl	sprintf
	ldr	x8, [x21, :lo12:global_ebc]
	mov	w9, #35010
	add	w20, w0, w20
	add	x9, x8, x9
	ldrb	w10, [x9]
	ldrb	w11, [x9, #1]
	orr	w10, w11, w10
	tst	w10, #0xff
	strb	w10, [x9, #2]
	b.eq	.LBB51_2
	mov	w2, wzr
	b	.LBB51_3
.LBB51_2:
	ldrb	w8, [x8, #2078]
	eor	w2, w8, #0x1
.LBB51_3:
	adrp	x1, .L.str.246
	add	x0, x19, w20, sxtw
	add	x1, x1, :lo12:.L.str.246
	bl	sprintf
	add	w8, w0, w20
	ldr	x21, [sp, #16]
	ldp	x20, x19, [sp, #32]
	sxtw	x0, w8
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end51:
	.size	ebc_state_read, .Lfunc_end51-ebc_state_read

	.p2align	2
	.type	ebc_buf_state_read,@function
ebc_buf_state_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	mov	x0, x2
	mov	x29, sp
	bl	ebc_buf_state_show
	sxtw	x0, w0
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end52:
	.size	ebc_buf_state_read, .Lfunc_end52-ebc_buf_state_read

	.p2align	2
	.type	ebc_buf_state_write,@function
ebc_buf_state_write:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-48]!
	adrp	x8, global_ebc
	adrp	x1, .L.str.248
	mov	x0, x2
	add	x1, x1, :lo12:.L.str.248
	stp	x20, x19, [sp, #32]
	mov	x29, sp
	ldr	x20, [x8, :lo12:global_ebc]
	str	x21, [sp, #16]
	mov	x19, x3
	bl	strstr
	cbz	x0, .LBB53_3
	mov	w8, #35021
	add	x21, x20, x8
	ldrb	w8, [x21]
	cbnz	w8, .LBB53_3
	adrp	x1, dev_attr_dump_buffer
	ldr	x0, [x20, #304]
	add	x1, x1, :lo12:dev_attr_dump_buffer
	bl	device_create_file
	adrp	x1, dev_attr_force_overlay
	ldr	x0, [x20, #304]
	add	x1, x1, :lo12:dev_attr_force_overlay
	bl	device_create_file
	adrp	x1, dev_attr_wf_data
	ldr	x0, [x20, #304]
	add	x1, x1, :lo12:dev_attr_wf_data
	bl	device_create_file
	adrp	x1, dev_attr_overlay_wf_data
	ldr	x0, [x20, #304]
	add	x1, x1, :lo12:dev_attr_overlay_wf_data
	bl	device_create_file
	adrp	x1, dev_attr_ori_wf_data
	ldr	x0, [x20, #304]
	add	x1, x1, :lo12:dev_attr_ori_wf_data
	bl	device_create_file
	mov	w8, #1
	strb	w8, [x21]
.LBB53_3:
	mov	x0, x19
	ldr	x21, [sp, #16]
	ldp	x20, x19, [sp, #32]
	ldp	x29, x30, [sp], #48
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end53:
	.size	ebc_buf_state_write, .Lfunc_end53-ebc_buf_state_write

	.p2align	2
	.type	dump_buffer_write,@function
dump_buffer_write:
	sub	sp, sp, #64
	str	x30, [x18], #8
	stp	x29, x30, [sp, #16]
	adrp	x9, global_ebc
	str	x21, [sp, #32]
	mov	w1, wzr
	stp	x20, x19, [sp, #48]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	x20, x2
	add	x2, sp, #4
	mov	x0, x20
	add	x29, sp, #16
	mov	x19, x3
	str	x8, [sp, #8]
	ldr	x21, [x9, :lo12:global_ebc]
	str	wzr, [sp, #4]
	bl	kstrtouint
	cbnz	w0, .LBB54_4
	mov	w8, #35016
	ldr	w9, [sp, #4]
	str	w9, [x21, x8]
.LBB54_2:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	b.ne	.LBB54_5
	mov	x0, x19
	ldr	x21, [sp, #32]
	ldp	x20, x19, [sp, #48]
	ldp	x29, x30, [sp, #16]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #64
	ret
.LBB54_4:
	adrp	x1, .L.str.239
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.239
	mov	x2, x20
	bl	_dev_err
	mov	x19, #-1
	b	.LBB54_2
.LBB54_5:
	bl	__stack_chk_fail
.Lfunc_end54:
	.size	dump_buffer_write, .Lfunc_end54-dump_buffer_write

	.p2align	2
	.type	force_overlay_write,@function
force_overlay_write:
	sub	sp, sp, #64
	str	x30, [x18], #8
	stp	x29, x30, [sp, #16]
	adrp	x9, global_ebc
	str	x21, [sp, #32]
	mov	w1, wzr
	stp	x20, x19, [sp, #48]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	x20, x2
	add	x2, sp, #4
	mov	x0, x20
	add	x29, sp, #16
	mov	x19, x3
	str	x8, [sp, #8]
	ldr	x21, [x9, :lo12:global_ebc]
	str	wzr, [sp, #4]
	bl	kstrtouint
	cbnz	w0, .LBB55_4
	ldr	w8, [sp, #4]
	cmp	w8, #0
	mov	w8, #35020
	cset	w9, ne
	strb	w9, [x21, x8]
.LBB55_2:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	b.ne	.LBB55_5
	mov	x0, x19
	ldr	x21, [sp, #32]
	ldp	x20, x19, [sp, #48]
	ldp	x29, x30, [sp, #16]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #64
	ret
.LBB55_4:
	adrp	x1, .L.str.239
	ldr	x0, [x21]
	add	x1, x1, :lo12:.L.str.239
	mov	x2, x20
	bl	_dev_err
	mov	x19, #-1
	b	.LBB55_2
.LBB55_5:
	bl	__stack_chk_fail
.Lfunc_end55:
	.size	force_overlay_write, .Lfunc_end55-force_overlay_write

	.p2align	2
	.type	wf_data_write,@function
wf_data_write:
	sub	sp, sp, #112
	str	x30, [x18], #8
	adrp	x8, global_ebc
	stp	x26, x25, [sp, #48]
	adrp	x1, .L.str.248
	mov	x0, x2
	add	x1, x1, :lo12:.L.str.248
	stp	x29, x30, [sp, #16]
	ldr	x25, [x8, :lo12:global_ebc]
	stp	x28, x27, [sp, #32]
	stp	x24, x23, [sp, #64]
	add	x29, sp, #16
	stp	x22, x21, [sp, #80]
	ldr	w8, [x25, #1800]
	stp	x20, x19, [sp, #96]
	ldr	w9, [x25, #1808]
	mov	x19, x3
	ldr	x26, [x25, #1824]
	cmp	w9, w8
	csel	w20, w9, w8, gt
	bl	strstr
	cbnz	x0, .LBB56_3
	mov	w8, wzr
.LBB56_2:
	mov	w9, #35022
	mov	x0, x19
	ldp	x20, x19, [sp, #96]
	strb	w8, [x25, x9]
	ldp	x22, x21, [sp, #80]
	ldp	x24, x23, [sp, #64]
	ldp	x26, x25, [sp, #48]
	ldp	x28, x27, [sp, #32]
	ldp	x29, x30, [sp, #16]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #112
	ret
.LBB56_3:
	adrp	x0, .L.str.252
	mov	w1, w20
	add	x0, x0, :lo12:.L.str.252
	str	x19, [sp, #8]
	bl	_printk
	adrp	x22, .L.str.253
	adrp	x23, .L.str.254
	mov	x21, xzr
	lsl	x27, x20, #10
	add	x22, x22, :lo12:.L.str.253
	add	x23, x23, :lo12:.L.str.254
.LBB56_4:
	mov	x24, xzr
.LBB56_5:
	mov	x0, x22
	mov	w1, w24
	mov	w2, w21
	bl	_printk
	cmp	w20, #1
	b.lt	.LBB56_8
	add	x8, x21, x24, lsl #5
	mov	x28, xzr
	add	x19, x26, x8
.LBB56_7:
	ldrb	w1, [x19, w28, sxtw]
	mov	x0, x23
	bl	_printk
	add	x28, x28, #1024
	cmp	x27, x28
	b.ne	.LBB56_7
.LBB56_8:
	add	x24, x24, #1
	cmp	x24, #32
	b.ne	.LBB56_5
	add	x21, x21, #1
	cmp	x21, #32
	b.ne	.LBB56_4
	mov	w8, #1
	ldr	x19, [sp, #8]
	b	.LBB56_2
.Lfunc_end56:
	.size	wf_data_write, .Lfunc_end56-wf_data_write

	.p2align	2
	.type	overlay_wf_data_write,@function
overlay_wf_data_write:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-96]!
	adrp	x8, global_ebc
	adrp	x1, .L.str.248
	mov	x0, x2
	add	x1, x1, :lo12:.L.str.248
	stp	x26, x25, [sp, #32]
	mov	x29, sp
	ldr	x8, [x8, :lo12:global_ebc]
	stp	x20, x19, [sp, #80]
	stp	x28, x27, [sp, #16]
	mov	x19, x3
	stp	x24, x23, [sp, #48]
	ldr	x25, [x8, #1832]
	stp	x22, x21, [sp, #64]
	ldr	w20, [x8, #1804]
	bl	strstr
	cbnz	x0, .LBB57_2
.LBB57_1:
	mov	x0, x19
	ldp	x20, x19, [sp, #80]
	ldp	x22, x21, [sp, #64]
	ldp	x24, x23, [sp, #48]
	ldp	x26, x25, [sp, #32]
	ldp	x28, x27, [sp, #16]
	ldp	x29, x30, [sp], #96
	ldr	x30, [x18, #-8]!
	ret
.LBB57_2:
	adrp	x0, .L.str.252
	mov	w1, w20
	add	x0, x0, :lo12:.L.str.252
	bl	_printk
	adrp	x22, .L.str.253
	adrp	x23, .L.str.254
	mov	x21, xzr
	lsl	x26, x20, #10
	add	x22, x22, :lo12:.L.str.253
	add	x23, x23, :lo12:.L.str.254
.LBB57_3:
	mov	x24, xzr
.LBB57_4:
	mov	x0, x22
	mov	w1, w24
	mov	w2, w21
	bl	_printk
	cmp	w20, #1
	b.lt	.LBB57_7
	add	x8, x21, x24, lsl #5
	mov	x27, xzr
	add	x28, x25, x8
.LBB57_6:
	ldrb	w1, [x28, w27, sxtw]
	mov	x0, x23
	bl	_printk
	add	x27, x27, #1024
	cmp	x26, x27
	b.ne	.LBB57_6
.LBB57_7:
	add	x24, x24, #1
	cmp	x24, #32
	b.ne	.LBB57_4
	add	x21, x21, #1
	cmp	x21, #32
	b.ne	.LBB57_3
	b	.LBB57_1
.Lfunc_end57:
	.size	overlay_wf_data_write, .Lfunc_end57-overlay_wf_data_write

	.p2align	2
	.type	ori_wf_data_write,@function
ori_wf_data_write:
	sub	sp, sp, #160
	str	x30, [x18], #8
	stp	x29, x30, [sp, #64]
	add	x29, sp, #64
	stp	x28, x27, [sp, #80]
	mov	w9, #-1
	stp	x26, x25, [sp, #96]
	mov	w0, #262144
	stp	x24, x23, [sp, #112]
	mov	w1, #3520
	stp	x22, x21, [sp, #128]
	mov	x21, x2
	stp	x20, x19, [sp, #144]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	x19, x3
	stur	x8, [x29, #-8]
	stp	w9, w9, [sp, #8]
	stp	xzr, xzr, [sp, #40]
	stp	xzr, xzr, [sp, #24]
	str	xzr, [sp, #16]
	bl	kmalloc_large
	cbnz	x0, .LBB58_2
	adrp	x0, .L.str.257
	add	x0, x0, :lo12:.L.str.257
	bl	_printk
	b	.LBB58_17
.LBB58_2:
	adrp	x1, .L.str.248
	mov	x20, x0
	str	x0, [sp, #40]
	add	x1, x1, :lo12:.L.str.248
	mov	x0, x21
	bl	strstr
	cbnz	x0, .LBB58_4
	adrp	x0, .L.str.260
	add	x0, x0, :lo12:.L.str.260
	b	.LBB58_16
.LBB58_4:
	adrp	x1, .L.str.258
	add	x2, sp, #12
	add	x1, x1, :lo12:.L.str.258
	add	x3, sp, #8
	mov	x0, x21
	bl	sscanf
	ldp	w3, w2, [sp, #8]
	adrp	x0, .L.str.259
	adrp	x1, .L__func__.ori_wf_data_write
	add	x0, x0, :lo12:.L.str.259
	add	x1, x1, :lo12:.L__func__.ori_wf_data_write
	bl	_printk
	ldr	w1, [sp, #12]
	cmp	w1, #8
	b.hi	.LBB58_15
	ldr	w2, [sp, #8]
	tbnz	w2, #31, .LBB58_15
	cmp	w2, #50
	b.gt	.LBB58_15
	add	x0, sp, #16
	mov	w3, #32
	bl	epd_lut_get_original
	ldr	w21, [sp, #16]
	adrp	x0, .L.str.252
	add	x0, x0, :lo12:.L.str.252
	mov	w1, w21
	bl	_printk
	adrp	x23, .L.str.253
	adrp	x24, .L.str.254
	mov	x22, xzr
	lsl	x26, x21, #10
	add	x23, x23, :lo12:.L.str.253
	add	x24, x24, :lo12:.L.str.254
.LBB58_8:
	mov	x25, xzr
.LBB58_9:
	mov	x0, x23
	mov	w1, w25
	mov	w2, w22
	bl	_printk
	cmp	w21, #1
	b.lt	.LBB58_12
	add	x8, x22, x25, lsl #5
	mov	x27, xzr
	add	x28, x20, x8
.LBB58_11:
	ldrb	w1, [x28, w27, sxtw]
	mov	x0, x24
	bl	_printk
	add	x27, x27, #1024
	cmp	x26, x27
	b.ne	.LBB58_11
.LBB58_12:
	add	x25, x25, #1
	cmp	x25, #32
	b.ne	.LBB58_9
	add	x22, x22, #1
	cmp	x22, #32
	b.ne	.LBB58_8
	mov	x0, x20
	bl	kfree
	b	.LBB58_17
.LBB58_15:
	adrp	x0, .L.str.261
	add	x0, x0, :lo12:.L.str.261
.LBB58_16:
	adrp	x1, .L__func__.ori_wf_data_write
	add	x1, x1, :lo12:.L__func__.ori_wf_data_write
	bl	_printk
.LBB58_17:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldur	x9, [x29, #-8]
	cmp	x8, x9
	b.ne	.LBB58_19
	mov	x0, x19
	ldp	x20, x19, [sp, #144]
	ldp	x22, x21, [sp, #128]
	ldp	x24, x23, [sp, #112]
	ldp	x26, x25, [sp, #96]
	ldp	x28, x27, [sp, #80]
	ldp	x29, x30, [sp, #64]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #160
	ret
.LBB58_19:
	bl	__stack_chk_fail
.Lfunc_end58:
	.size	ori_wf_data_write, .Lfunc_end58-ori_wf_data_write

	.p2align	2
	.type	auto_frame_state_read,@function
auto_frame_state_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	adrp	x8, global_ebc
	mov	x29, sp
	ldr	x8, [x8, :lo12:global_ebc]
	ldp	w10, w9, [x8, #188]
	mul	w9, w10, w9
	cbz	w9, .LBB59_4
	ldr	x11, [x8, #1480]
	mov	w10, wzr
.LBB59_2:
	ldrb	w8, [x11, w10, sxtw]
	cbnz	w8, .LBB59_5
	add	w10, w10, #1
	cmp	w9, w10
	b.ne	.LBB59_2
.LBB59_4:
	mov	w8, #2608
	mov	w0, #2
	strb	wzr, [x2, #2]
	strh	w8, [x2]
	b	.LBB59_6
.LBB59_5:
	adrp	x1, .L.str.237
	mov	x0, x2
	add	x1, x1, :lo12:.L.str.237
	mov	w2, w8
	bl	sprintf
	sxtw	x0, w0
.LBB59_6:
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end59:
	.size	auto_frame_state_read, .Lfunc_end59-auto_frame_state_read

	.p2align	2
	.type	ebc_debug_level_read,@function
ebc_debug_level_read:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-16]!
	adrp	x8, global_ebc
	adrp	x1, .L.str.237
	mov	x0, x2
	add	x1, x1, :lo12:.L.str.237
	mov	x29, sp
	ldr	x8, [x8, :lo12:global_ebc]
	ldr	w2, [x8, #2088]
	bl	sprintf
	sxtw	x0, w0
	ldp	x29, x30, [sp], #16
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end60:
	.size	ebc_debug_level_read, .Lfunc_end60-ebc_debug_level_read

	.p2align	2
	.type	ebc_debug_level_write,@function
ebc_debug_level_write:
	sub	sp, sp, #64
	str	x30, [x18], #8
	stp	x29, x30, [sp, #16]
	adrp	x9, global_ebc
	str	x21, [sp, #32]
	mov	w1, wzr
	stp	x20, x19, [sp, #48]
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	mov	x20, x2
	add	x2, sp, #4
	mov	x0, x20
	add	x29, sp, #16
	mov	x19, x3
	str	x8, [sp, #8]
	ldr	x21, [x9, :lo12:global_ebc]
	str	wzr, [sp, #4]
	bl	kstrtouint
	cbnz	w0, .LBB61_4
	ldr	w8, [sp, #4]
	str	w8, [x21, #2088]
.LBB61_2:
	mrs	x8, SP_EL0
	ldr	x8, [x8, #1584]
	ldr	x9, [sp, #8]
	cmp	x8, x9
	b.ne	.LBB61_5
	mov	x0, x19
	ldr	x21, [sp, #32]
	ldp	x20, x19, [sp, #48]
	ldp	x29, x30, [sp, #16]
	ldr	x30, [x18, #-8]!
	add	sp, sp, #64
	ret
.LBB61_4:
	adrp	x1, .L.str.239
	ldr	x0, [x21, #304]
	add	x1, x1, :lo12:.L.str.239
	mov	x2, x20
	bl	_dev_err
	mov	x19, #-1
	b	.LBB61_2
.LBB61_5:
	bl	__stack_chk_fail
.Lfunc_end61:
	.size	ebc_debug_level_write, .Lfunc_end61-ebc_debug_level_write

	.p2align	2
	.type	ebc_suspend,@function
ebc_suspend:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	str	x19, [sp, #16]
	ldr	x19, [x0, #120]
	mov	w8, #1
	mov	x29, sp
	ldr	x0, [x19, #16]
	str	w8, [x19, #2116]
	cbz	x0, .LBB62_2
	ldr	x8, [x0, #40]
	blr	x8
.LBB62_2:
	adrp	x1, .L.str.265
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.265
	bl	_dev_info
	ldr	x19, [sp, #16]
	mov	w0, wzr
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end62:
	.size	ebc_suspend, .Lfunc_end62-ebc_suspend

	.p2align	2
	.type	ebc_resume,@function
ebc_resume:
	str	x30, [x18], #8
	stp	x29, x30, [sp, #-32]!
	str	x19, [sp, #16]
	ldr	x19, [x0, #120]
	mov	x29, sp
	ldr	x0, [x19, #16]
	cbz	x0, .LBB63_2
	ldr	x8, [x0, #48]
	blr	x8
.LBB63_2:
	adrp	x1, .L.str.266
	ldr	x0, [x19, #304]
	add	x1, x1, :lo12:.L.str.266
	str	wzr, [x19, #2116]
	bl	_dev_info
	ldr	x19, [sp, #16]
	mov	w0, wzr
	ldp	x29, x30, [sp], #32
	ldr	x30, [x18, #-8]!
	ret
.Lfunc_end63:
	.size	ebc_resume, .Lfunc_end63-ebc_resume

	.type	ebc_driver,@object
	.data
	.p2align	3
ebc_driver:
	.xword	ebc_probe
	.xword	ebc_remove
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	.L.str
	.xword	0
	.xword	0
	.xword	0
	.byte	0
	.zero	3
	.word	0
	.xword	ebc_match
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	ebc_pm
	.xword	0
	.xword	0
	.xword	0
	.byte	0
	.byte	0
	.zero	6
	.size	ebc_driver, 208

	.type	__UNIQUE_ID___addressable_ebc_init536,@object
	.section	.discard.addressable,"aw",@progbits
	.p2align	3
__UNIQUE_ID___addressable_ebc_init536:
	.xword	ebc_init
	.size	__UNIQUE_ID___addressable_ebc_init536, 8

	.type	__exitcall_ebc_exit,@object
	.section	.exitcall.exit,"aw",@progbits
	.p2align	3
__exitcall_ebc_exit:
	.xword	ebc_exit
	.size	__exitcall_ebc_exit, 8

	.type	__UNIQUE_ID_author537,@object
	.section	.modinfo,"a",@progbits
__UNIQUE_ID_author537:
	.asciz	"rkebc.author=Zorro Liu <zorro.liu@rock-chips.com>"
	.size	__UNIQUE_ID_author537, 50

	.type	__UNIQUE_ID_description538,@object
__UNIQUE_ID_description538:
	.asciz	"rkebc.description=ROCKCHIP EBC Driver"
	.size	__UNIQUE_ID_description538, 38

	.type	__UNIQUE_ID_file539,@object
__UNIQUE_ID_file539:
	.asciz	"rkebc.file=$EBC_DEV_PATH/rkebc"
	.size	__UNIQUE_ID_file539, 31

	.type	__UNIQUE_ID_license540,@object
__UNIQUE_ID_license540:
	.asciz	"rkebc.license=GPL v2"
	.size	__UNIQUE_ID_license540, 21

	.type	.L.str,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"ebc-dev"
	.size	.L.str, 8

	.type	ebc_match,@object
	.section	.rodata,"a",@progbits
	.p2align	3
ebc_match:
	.zero	32
	.zero	32
	.asciz	"rockchip,ebc-dev\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
	.xword	0
	.zero	200
	.size	ebc_match, 400

	.type	ebc_pm,@object
	.p2align	3
ebc_pm:
	.xword	0
	.xword	0
	.xword	ebc_suspend
	.xword	ebc_resume
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.size	ebc_pm, 184

	.type	.L.str.1,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"rockchip ebc driver %s probe\n"
	.size	.L.str.1, 30

	.type	.L.str.2,@object
.L.str.2:
	.asciz	"10.13"
	.size	.L.str.2, 6

	.type	global_ebc,@object
	.local	global_ebc
	.comm	global_ebc,8,8
	.type	.L.str.3,@object
.L.str.3:
	.asciz	"ebc_tcon"
	.size	.L.str.3, 9

	.type	.L.str.4,@object
.L.str.4:
	.asciz	"not find ebc tcon\n"
	.size	.L.str.4, 19

	.type	.L.str.5,@object
.L.str.5:
	.asciz	"cpu-code"
	.size	.L.str.5, 9

	.type	.L.str.6,@object
.L.str.6:
	.asciz	"no chip info\n"
	.size	.L.str.6, 14

	.type	.L.str.7,@object
.L.str.7:
	.asciz	"read chip info failed\n"
	.size	.L.str.7, 23

	.type	.L.str.8,@object
.L.str.8:
	.asciz	"chip err\n"
	.size	.L.str.8, 10

	.type	.L.str.9,@object
.L.str.9:
	.asciz	"pmic"
	.size	.L.str.9, 5

	.type	.L.str.10,@object
.L.str.10:
	.asciz	"wrong pmics number\n"
	.size	.L.str.10, 20

	.type	.L.str.11,@object
.L.str.11:
	.asciz	"not find pmic node\n"
	.size	.L.str.11, 20

	.type	.L.str.12,@object
.L.str.12:
	.asciz	"not find pmic i2c client\n"
	.size	.L.str.12, 26

	.type	.L.str.13,@object
.L.str.13:
	.asciz	"use pmic%d\n"
	.size	.L.str.13, 12

	.type	.L.str.14,@object
.L.str.14:
	.asciz	"vcom"
	.size	.L.str.14, 5

	.type	.L.str.15,@object
.L.str.15:
	.asciz	"Failed to get vcom regulator\n"
	.size	.L.str.15, 30

	.type	.L.str.16,@object
.L.str.16:
	.asciz	"thermal-zone"
	.size	.L.str.16, 13

	.type	.L.str.17,@object
.L.str.17:
	.asciz	"Failed to get thermal zone name\n"
	.size	.L.str.17, 33

	.type	.L.str.18,@object
.L.str.18:
	.asciz	"Failed to get thermal device\n"
	.size	.L.str.18, 30

	.type	.L.str.19,@object
.L.str.19:
	.asciz	"Get PMIC device failed\n"
	.size	.L.str.19, 24

	.type	.L.str.20,@object
.L.str.20:
	.asciz	"ebc-use-soft-tcon"
	.size	.L.str.20, 18

	.type	.L.str.21,@object
.L.str.21:
	.asciz	"ebc-repair-enable"
	.size	.L.str.21, 18

	.type	.L.str.22,@object
.L.str.22:
	.asciz	"ebc-dmc-notify-enable"
	.size	.L.str.22, 22

	.type	.L.str.23,@object
.L.str.23:
	.asciz	"failed to probe panel: %d\n"
	.size	.L.str.23, 27

	.type	.L.str.24,@object
.L.str.24:
	.asciz	"soft tcon: not support panel rearrange and gate dummy\n"
	.size	.L.str.24, 55

	.type	.L.str.25,@object
.L.str.25:
	.asciz	"e6: not support panel rearrange and gate dummy\n"
	.size	.L.str.25, 48

	.type	.L.str.26,@object
.L.str.26:
	.asciz	"vpos1"
	.size	.L.str.26, 6

	.type	.L.str.27,@object
.L.str.27:
	.asciz	"Failed to get vpos1 regulator\n"
	.size	.L.str.27, 31

	.type	.L.str.28,@object
.L.str.28:
	.asciz	"vpos2"
	.size	.L.str.28, 6

	.type	.L.str.29,@object
.L.str.29:
	.asciz	"Failed to get vpos2 regulator\n"
	.size	.L.str.29, 31

	.type	.L.str.30,@object
.L.str.30:
	.asciz	"vpos3"
	.size	.L.str.30, 6

	.type	.L.str.31,@object
.L.str.31:
	.asciz	"Failed to get vpos3 regulator\n"
	.size	.L.str.31, 31

	.type	.L.str.32,@object
.L.str.32:
	.asciz	"vneg1"
	.size	.L.str.32, 6

	.type	.L.str.33,@object
.L.str.33:
	.asciz	"Failed to get vneg1 regulator\n"
	.size	.L.str.33, 31

	.type	.L.str.34,@object
.L.str.34:
	.asciz	"vneg2"
	.size	.L.str.34, 6

	.type	.L.str.35,@object
.L.str.35:
	.asciz	"Failed to get vneg2 regulator\n"
	.size	.L.str.35, 31

	.type	.L.str.36,@object
.L.str.36:
	.asciz	"vneg3"
	.size	.L.str.36, 6

	.type	.L.str.37,@object
.L.str.37:
	.asciz	"Failed to get vneg3 regulator\n"
	.size	.L.str.37, 31

	.type	.L.str.38,@object
.L.str.38:
	.asciz	"vgh"
	.size	.L.str.38, 4

	.type	.L.str.39,@object
.L.str.39:
	.asciz	"Failed to get vgh regulator\n"
	.size	.L.str.39, 29

	.type	.L.str.40,@object
.L.str.40:
	.asciz	"vgl"
	.size	.L.str.40, 4

	.type	.L.str.41,@object
.L.str.41:
	.asciz	"Failed to get vgl regulator\n"
	.size	.L.str.41, 29

	.type	.L.str.42,@object
.L.str.42:
	.asciz	"lut table init failed\n"
	.size	.L.str.42, 23

	.type	.L.str.43,@object
.L.str.43:
	.asciz	"buffer manage init failed\n"
	.size	.L.str.43, 27

	.type	.L.str.44,@object
.L.str.44:
	.asciz	"task init failed\n"
	.size	.L.str.44, 18

	.type	.L.str.45,@object
.L.str.45:
	.asciz	"rockchip ebc driver %s probe success\n"
	.size	.L.str.45, 38

	.type	.L.str.46,@object
.L.str.46:
	.asciz	"[%s] buffer %d frame done, wake up ebc task\n"
	.size	.L.str.46, 45

	.type	.L.str.47,@object
.L.str.47:
	.asciz	"FRAME DONE CALLBACK"
	.size	.L.str.47, 20

	.type	ebc_flip_wq,@object
	.data
	.p2align	3
ebc_flip_wq:
	.zero	4
	.zero	4
	.xword	ebc_flip_wq+8
	.xword	ebc_flip_wq+8
	.size	ebc_flip_wq, 24

	.type	ebc_task,@object
	.local	ebc_task
	.comm	ebc_task,8,8
	.type	.L.str.48,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.48:
	.asciz	"panel,width"
	.size	.L.str.48, 12

	.type	.L.str.49,@object
.L.str.49:
	.asciz	"panel,height"
	.size	.L.str.49, 13

	.type	.L.str.50,@object
.L.str.50:
	.asciz	"panel,vir_width"
	.size	.L.str.50, 16

	.type	.L.str.51,@object
.L.str.51:
	.asciz	"panel,vir_height"
	.size	.L.str.51, 17

	.type	.L.str.52,@object
.L.str.52:
	.asciz	"panel,sdck"
	.size	.L.str.52, 11

	.type	.L.str.53,@object
.L.str.53:
	.asciz	"panel,lsl"
	.size	.L.str.53, 10

	.type	.L.str.54,@object
.L.str.54:
	.asciz	"panel,lbl"
	.size	.L.str.54, 10

	.type	.L.str.55,@object
.L.str.55:
	.asciz	"panel,ldl"
	.size	.L.str.55, 10

	.type	.L.str.56,@object
.L.str.56:
	.asciz	"panel,lel"
	.size	.L.str.56, 10

	.type	.L.str.57,@object
.L.str.57:
	.asciz	"panel,gdck-sta"
	.size	.L.str.57, 15

	.type	.L.str.58,@object
.L.str.58:
	.asciz	"panel,lgonl"
	.size	.L.str.58, 12

	.type	.L.str.59,@object
.L.str.59:
	.asciz	"panel,fsl"
	.size	.L.str.59, 10

	.type	.L.str.60,@object
.L.str.60:
	.asciz	"panel,fbl"
	.size	.L.str.60, 10

	.type	.L.str.61,@object
.L.str.61:
	.asciz	"panel,fdl"
	.size	.L.str.61, 10

	.type	.L.str.62,@object
.L.str.62:
	.asciz	"panel,fel"
	.size	.L.str.62, 10

	.type	.L.str.63,@object
.L.str.63:
	.asciz	"panel,panel_bit_depth"
	.size	.L.str.63, 22

	.type	.L.str.64,@object
.L.str.64:
	.asciz	"panel,panel_16bit"
	.size	.L.str.64, 18

	.type	.L.str.65,@object
.L.str.65:
	.asciz	"panel,panel_color"
	.size	.L.str.65, 18

	.type	.L.str.66,@object
.L.str.66:
	.asciz	"panel,mirror"
	.size	.L.str.66, 13

	.type	.L.str.67,@object
.L.str.67:
	.asciz	"panel,width-mm"
	.size	.L.str.67, 15

	.type	.L.str.68,@object
.L.str.68:
	.asciz	"panel,height-mm"
	.size	.L.str.68, 16

	.type	.L.str.69,@object
.L.str.69:
	.asciz	"panel,rearrange"
	.size	.L.str.69, 16

	.type	.L.str.70,@object
.L.str.70:
	.asciz	"panel,sdoe_mode"
	.size	.L.str.70, 16

	.type	.L.str.71,@object
.L.str.71:
	.asciz	"panel,sdce_width"
	.size	.L.str.71, 17

	.type	.L.str.72,@object
.L.str.72:
	.asciz	"panel,lel-keep-clk"
	.size	.L.str.72, 19

	.type	.L.str.73,@object
.L.str.73:
	.asciz	"panel,gds"
	.size	.L.str.73, 10

	.type	.L.str.74,@object
.L.str.74:
	.asciz	"panel,gdl"
	.size	.L.str.74, 10

	.type	.L.str.75,@object
.L.str.75:
	.asciz	"pmic-early-power-on"
	.size	.L.str.75, 20

	.type	.L.str.76,@object
.L.str.76:
	.asciz	"waveform-region"
	.size	.L.str.76, 16

	.type	.L.str.77,@object
.L.str.77:
	.asciz	"wf,mode_table"
	.size	.L.str.77, 14

	.type	.L.str.78,@object
.L.str.78:
	.asciz	"%s:%d: failed to get mem from reserved\n"
	.size	.L.str.78, 40

	.type	.L__func__.ebc_lut_table_init,@object
.L__func__.ebc_lut_table_init:
	.asciz	"ebc_lut_table_init"
	.size	.L__func__.ebc_lut_table_init, 19

	.type	.L.str.79,@object
.L.str.79:
	.asciz	"Failed to read waveform from mem, we use waveform file from kernel file instead\n"
	.size	.L.str.79, 81

	.type	.L.str.80,@object
.L.str.80:
	.asciz	"Failed to read waveform file from kernel, no waveform!!!\n"
	.size	.L.str.80, 58

	.type	.L.str.81,@object
.L.str.81:
	.asciz	"ebc-disable-osd"
	.size	.L.str.81, 16

	.type	.L.str.82,@object
.L.str.82:
	.asciz	"ebc-disable-transition"
	.size	.L.str.82, 23

	.type	.L.str.83,@object
.L.str.83:
	.asciz	"failed to alloc direct fb %d from cma, ret: %d\n"
	.size	.L.str.83, 48

	.type	.L.str.84,@object
.L.str.84:
	.asciz	"failed to alloc prev_lut_buf from cma, ret: %d\n"
	.size	.L.str.84, 48

	.type	.L.str.85,@object
.L.str.85:
	.asciz	"failed to alloc cur_lut_buf from cma, ret: %d\n"
	.size	.L.str.85, 47

	.type	.L.str.86,@object
.L.str.86:
	.asciz	"failed to init ebc buf list, ret: %d\n"
	.size	.L.str.86, 38

	.type	.L.str.87,@object
.L.str.87:
	.asciz	"ebc-max-dsp-fb-num"
	.size	.L.str.87, 19

	.type	.L.str.88,@object
.L.str.88:
	.asciz	"failed to alloc ebc dsp buf %d from dma, ret: %d\n"
	.size	.L.str.88, 50

	.type	.L.str.89,@object
.L.str.89:
	.asciz	"failed to init ebc dsp buf %d from dma, ret: %d\n"
	.size	.L.str.89, 49

	.type	.L.str.90,@object
.L.str.90:
	.asciz	"failed to alloc ebc osd buf %d from dma, ret: %d\n"
	.size	.L.str.90, 50

	.type	.L.str.91,@object
.L.str.91:
	.asciz	"failed to alloc wf_table_buf from dma, ret: %d\n"
	.size	.L.str.91, 48

	.type	.L.str.92,@object
.L.str.92:
	.asciz	"failed to alloc trans_lut from dma, ret: %d\n"
	.size	.L.str.92, 45

	.type	.L.str.93,@object
.L.str.93:
	.asciz	"failed to alloc auto_image_new from dma, ret: %d\n"
	.size	.L.str.93, 50

	.type	.L.str.94,@object
.L.str.94:
	.asciz	"failed to alloc auto_image_old from dma, ret: %d\n"
	.size	.L.str.94, 50

	.type	.L.str.95,@object
.L.str.95:
	.asciz	"failed to alloc auto_frame_count from dma, ret: %d\n"
	.size	.L.str.95, 52

	.type	.L.str.96,@object
.L.str.96:
	.asciz	"failed to alloc auto_wf_index from dma, ret: %d\n"
	.size	.L.str.96, 49

	.type	.L.str.97,@object
.L.str.97:
	.asciz	"failed to alloc auto_image_ghost from dma, ret: %d\n"
	.size	.L.str.97, 52

	.type	.L.str.98,@object
.L.str.98:
	.asciz	"ebc_assist_task"
	.size	.L.str.98, 16

	.type	ebc_assist_task,@object
	.local	ebc_assist_task
	.comm	ebc_assist_task,8,8
	.type	.L.str.99,@object
.L.str.99:
	.asciz	"failed to create ebc_assist_task thread\n"
	.size	.L.str.99, 41

	.type	.L.str.100,@object
.L.str.100:
	.asciz	"ebc_task"
	.size	.L.str.100, 9

	.type	.L.str.101,@object
.L.str.101:
	.asciz	"failed to create ebc_task thread\n"
	.size	.L.str.101, 34

	.type	.L.str.102,@object
.L.str.102:
	.asciz	"%s"
	.size	.L.str.102, 3

	.type	.L.str.103,@object
.L.str.103:
	.asciz	"ebc-delay-power-off"
	.size	.L.str.103, 20

	.type	.L.str.104,@object
.L.str.104:
	.asciz	"ebc-delay-ghost-rm"
	.size	.L.str.104, 19

	.type	.L.str.105,@object
.L.str.105:
	.asciz	"[%s] no buffer, exit\n"
	.size	.L.str.105, 22

	.type	.L.str.106,@object
.L.str.106:
	.asciz	"ASSIST THREAD"
	.size	.L.str.106, 14

	.type	.L.str.107,@object
.L.str.107:
	.asciz	"[%s] lut mode, exit\n"
	.size	.L.str.107, 21

	.type	ebc_assist_finished_flag_sem,@object
	.data
	.p2align	3
ebc_assist_finished_flag_sem:
	.zero	4
	.word	1
	.xword	ebc_assist_finished_flag_sem+8
	.xword	ebc_assist_finished_flag_sem+8
	.size	ebc_assist_finished_flag_sem, 24

	.type	_8_8bit_mask,@object
	.section	.rodata,"a",@progbits
	.p2align	3
_8_8bit_mask:
	.xword	255
	.xword	65280
	.xword	16711680
	.xword	4278190080
	.xword	1095216660480
	.xword	280375465082880
	.xword	71776119061217280
	.xword	-72057594037927936
	.size	_8_8bit_mask, 64

	.type	.L.str.108,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.108:
	.asciz	"[%s] overlay left: %s, frame total: %d, osd frame total: %d\n"
	.size	.L.str.108, 61

	.type	.L.str.109,@object
.L.str.109:
	.asciz	"LEFT"
	.size	.L.str.109, 5

	.type	.L.str.110,@object
.L.str.110:
	.asciz	"RIGHT"
	.size	.L.str.110, 6

	.type	.L.str.111,@object
.L.str.111:
	.asciz	"LEFT & RIGHT"
	.size	.L.str.111, 13

	.type	.L.str.112,@object
.L.str.112:
	.asciz	"true"
	.size	.L.str.112, 5

	.type	.L.str.113,@object
.L.str.113:
	.asciz	"false"
	.size	.L.str.113, 6

	.type	.L__const.get_normal_panel_soft_tcon_auto_data.shift_table,@object
.L__const.get_normal_panel_soft_tcon_auto_data.shift_table:
	.asciz	"\016\f\n\b\006\004\002"
	.size	.L__const.get_normal_panel_soft_tcon_auto_data.shift_table, 8

	.type	.L.str.114,@object
.L.str.114:
	.asciz	"[%s] overlay left: %d, frame total: (%d, %d, %d)\n"
	.size	.L.str.114, 50

	.type	.L__const.get_normal_panel_auto_data.shift_table,@object
	.section	.rodata.cst8,"aM",@progbits,8
.L__const.get_normal_panel_auto_data.shift_table:
	.ascii	"\000\002\004\006\b\n\f\016"
	.size	.L__const.get_normal_panel_auto_data.shift_table, 8

	.type	.L__const.get_normal_panel_auto_data.offset,@object
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	2
.L__const.get_normal_panel_auto_data.offset:
	.word	3
	.word	11
	.word	19
	.word	27
	.word	35
	.word	43
	.word	51
	.word	59
	.size	.L__const.get_normal_panel_auto_data.offset, 32

	.type	.L.str.115,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.115:
	.asciz	"[%s] dsp frameidx: %d, transition done: %s\n"
	.size	.L.str.115, 44

	.type	.L.str.116,@object
.L.str.116:
	.asciz	"[%s] dsp frameidx: %d, transition (enable: %s, done: %s)\n"
	.size	.L.str.116, 58

	.type	.L.str.117,@object
.L.str.117:
	.asciz	"[%s] ebc is idle, can flip the next frame\n"
	.size	.L.str.117, 43

	.type	.L.str.118,@object
.L.str.118:
	.asciz	"MAIN THREAD"
	.size	.L.str.118, 12

	.type	.L.str.119,@object
.L.str.119:
	.asciz	"[%s] refresh done: %s (dsp: %s, auto: %s), fast ghost rm done: %s\n"
	.size	.L.str.119, 67

	.type	.L.str.120,@object
.L.str.120:
	.asciz	"[%s] need bw repair: 0x%02x, need transition: 0x%02x, need overlay: 0x%02x, next buf_mode: %d, next ebc_mode: %d\n"
	.size	.L.str.120, 114

	.type	.L.str.121,@object
.L.str.121:
	.asciz	"[%s] has osd buf: %s, update osd buf: %s, has dsp buf: %s, update dsp buf: %s\n"
	.size	.L.str.121, 79

	.type	.L.str.122,@object
.L.str.122:
	.asciz	"[%s] update dsp buf for next frame\n"
	.size	.L.str.122, 36

	.type	.L.str.123,@object
.L.str.123:
	.asciz	"[%s] dsp frame start, refresh mode = %d, dsp frame total = %d, total = %d\n"
	.size	.L.str.123, 75

	.type	.L.str.124,@object
.L.str.124:
	.asciz	"FRAME START"
	.size	.L.str.124, 12

	.type	.L.str.125,@object
.L.str.125:
	.asciz	"[%s] dsp frame start, refresh mode = %d, dsp frame total = %d\n"
	.size	.L.str.125, 63

	.type	.L.str.126,@object
.L.str.126:
	.asciz	"[%s] no buffer, frame done\n"
	.size	.L.str.126, 28

	.type	.L.str.127,@object
.L.str.127:
	.asciz	"[%s] update lut_buffer"
	.size	.L.str.127, 23

	.type	.L.str.128,@object
.L.str.128:
	.asciz	"[%s] update direct_buffer-%d, index: %d, mode: %d\n"
	.size	.L.str.128, 51

	.type	.L.str.129,@object
.L.str.129:
	.asciz	"[%s] start processing the next frame\n"
	.size	.L.str.129, 38

	.type	.L.str.130,@object
.L.str.130:
	.asciz	"[%s] ebc hw power on res:%d\n"
	.size	.L.str.130, 29

	.type	.L.str.131,@object
.L.str.131:
	.asciz	"POWER"
	.size	.L.str.131, 6

	.type	.L.str.132,@object
.L.str.132:
	.asciz	"[%s] ebc hw power off res:%d\n"
	.size	.L.str.132, 30

	.type	.L.str.133,@object
.L.str.133:
	.asciz	"[%s] lut mode flip buffer\n"
	.size	.L.str.133, 27

	.type	.L.str.134,@object
.L.str.134:
	.asciz	"FLIP"
	.size	.L.str.134, 5

	.type	.L.str.135,@object
.L.str.135:
	.asciz	"/data/dump/lut_buffer_pre_Y8_%d_%d.yuv"
	.size	.L.str.135, 39

	.type	.L.str.136,@object
.L.str.136:
	.asciz	"/data/dump/lut_buffer_cur_Y8_%d_%d.yuv"
	.size	.L.str.136, 39

	.type	.L.str.137,@object
.L.str.137:
	.asciz	"[%s] lut has diff\n"
	.size	.L.str.137, 19

	.type	.L.str.138,@object
.L.str.138:
	.asciz	"\0013Data size %zu is less than 4 bytes\n"
	.size	.L.str.138, 38

	.type	.L.str.139,@object
.L.str.139:
	.asciz	"\0013Failed to open file: %s\n"
	.size	.L.str.139, 27

	.type	.L.str.140,@object
.L.str.140:
	.asciz	"\0013Failed to write to file: %ld\n"
	.size	.L.str.140, 32

	.type	.L.str.141,@object
.L.str.141:
	.asciz	"\0013Failed to write index: %ld\n"
	.size	.L.str.141, 30

	.type	.L.str.142,@object
.L.str.142:
	.asciz	"\0016Successfully wrote %zu bytes to %s\n"
	.size	.L.str.142, 38

	.type	.L.str.143,@object
.L.str.143:
	.asciz	"[%s] frame count: %d (size: %d) over flow in lut mode\n"
	.size	.L.str.143, 55

	.type	.L.str.144,@object
.L.str.144:
	.asciz	"LUT UPDATE"
	.size	.L.str.144, 11

	.type	.L.str.145,@object
.L.str.145:
	.asciz	"\001c[%d-->%d]: "
	.size	.L.str.145, 14

	.type	.L.str.146,@object
.L.str.146:
	.asciz	"\001c%d, "
	.size	.L.str.146, 7

	.type	.L.str.147,@object
.L.str.147:
	.asciz	"\n"
	.size	.L.str.147, 2

	.type	.L.str.148,@object
.L.str.148:
	.asciz	"/data/dump/prev_dsp_buf_Y8_%d_%d.yuv"
	.size	.L.str.148, 37

	.type	.L.str.149,@object
.L.str.149:
	.asciz	"/data/dump/curr_dsp_buf_Y8_%d_%d.yuv"
	.size	.L.str.149, 37

	.type	.L.str.150,@object
.L.str.150:
	.asciz	"/data/dump/auto_image_old_Y8_%d_%d.yuv"
	.size	.L.str.150, 39

	.type	.L.str.151,@object
.L.str.151:
	.asciz	"/data/dump/auto_image_new_Y8_%d_%d.yuv"
	.size	.L.str.151, 39

	.type	.L.str.152,@object
.L.str.152:
	.asciz	"/data/dump/auto_frame_count_Y8_%d_%d.yuv"
	.size	.L.str.152, 41

	.type	.L.str.153,@object
.L.str.153:
	.asciz	"/data/dump/auto_image_ghost_Y8_%d_%d.yuv"
	.size	.L.str.153, 41

	.type	.L.str.154,@object
.L.str.154:
	.asciz	"/data/dump/auto_wf_index_Y8_%d_%d.yuv"
	.size	.L.str.154, 38

	.type	.L.str.155,@object
.L.str.155:
	.asciz	"/data/dump/direct_buffer_Y8_%d_%d.yuv"
	.size	.L.str.155, 38

	.type	.L.str.156,@object
.L.str.156:
	.asciz	"/data/dump/curr_osd_buf_Y8_%d_%d.yuv"
	.size	.L.str.156, 37

	.type	.L.str.157,@object
.L.str.157:
	.asciz	"[%s] direct mode flip buffer index: %d\n"
	.size	.L.str.157, 40

	.type	.L.str.158,@object
.L.str.158:
	.asciz	"[%s] Ghost exists, needs to be cleared in fast mode.\n"
	.size	.L.str.158, 54

	.type	.L.str.159,@object
.L.str.159:
	.asciz	"AUTO UPDATE"
	.size	.L.str.159, 12

	.type	.L.str.160,@object
.L.str.160:
	.asciz	"[%s] No new ghost needs to be cleared in fast mode.\n"
	.size	.L.str.160, 53

	.type	.L.str.161,@object
.L.str.161:
	.asciz	"[%s] No ghost needs to be cleared in fast mode.\n"
	.size	.L.str.161, 49

	.type	.L.str.162,@object
.L.str.162:
	.asciz	"[%s] ebc buffer mode %d not support!\n"
	.size	.L.str.162, 38

	.type	.L.str.163,@object
.L.str.163:
	.asciz	"[%s] force temperature = %d\n"
	.size	.L.str.163, 29

	.type	.L.str.164,@object
.L.str.164:
	.asciz	"[%s] temperature = %d, out of range0~50 ,use 0 \n"
	.size	.L.str.164, 49

	.type	.L.str.165,@object
.L.str.165:
	.asciz	"[%s] temperature = %d, out of range0~50 ,use 50 \n"
	.size	.L.str.165, 50

	.type	.L.str.166,@object
.L.str.166:
	.asciz	"[%s] ebc_pmic_read_temp failed, ret = %d, use 25 \n"
	.size	.L.str.166, 51

	.type	.L.str.167,@object
.L.str.167:
	.asciz	"[%s] overlay_temperature_fix(%d) overflow, use origin temperature(%d)\n"
	.size	.L.str.167, 71

	.type	.L.str.168,@object
.L.str.168:
	.asciz	"[%s] normal_temperature_fix(%d) overflow, use origin temperature(%d)\n"
	.size	.L.str.168, 70

	.type	.L.str.169,@object
.L.str.169:
	.asciz	"[%s] lut update use overlay_temperature_fix = %d normal_temperature_fix = %d, origin temperature = %d\n"
	.size	.L.str.169, 103

	.type	.L.str.170,@object
.L.str.170:
	.asciz	"[%s] get lut data failed\n"
	.size	.L.str.170, 26

	.type	.L.str.171,@object
.L.str.171:
	.asciz	"[%s] osd lut data update\n"
	.size	.L.str.171, 26

	.type	.L.str.172,@object
.L.str.172:
	.asciz	"[%s] dsp lut data update\n"
	.size	.L.str.172, 26

	.type	.L.str.173,@object
.L.str.173:
	.asciz	"[%s] break part or full mode to auto mode\n"
	.size	.L.str.173, 43

	.type	.L.str.174,@object
.L.str.174:
	.asciz	"MODE CHANGE"
	.size	.L.str.174, 12

	.type	.L.str.175,@object
.L.str.175:
	.asciz	"[%s] part or full mode to auto(full) mode\n"
	.size	.L.str.175, 43

	.type	.L.str.176,@object
.L.str.176:
	.asciz	"[%s] part or full mode to auto(%s) mode\n"
	.size	.L.str.176, 41

	.type	.L.str.177,@object
.L.str.177:
	.asciz	"part"
	.size	.L.str.177, 5

	.type	.L.str.178,@object
.L.str.178:
	.asciz	"fast"
	.size	.L.str.178, 5

	.type	.L.str.179,@object
.L.str.179:
	.asciz	"[%s] overlay osd buffer to auto_image (%d, %d, %d, %d), complete: %s, overlay_enable: %d\n"
	.size	.L.str.179, 90

	.type	.L.str.180,@object
.L.str.180:
	.asciz	"[%s] update fast buffer to auto_image\n"
	.size	.L.str.180, 39

	.type	.L.str.181,@object
.L.str.181:
	.asciz	"[%s] auto(part) mode to part or full mode\n"
	.size	.L.str.181, 43

	.type	.L.str.182,@object
.L.str.182:
	.asciz	"[%s] auto(full) mode to part or full mode\n"
	.size	.L.str.182, 43

	.type	.L.str.183,@object
.L.str.183:
	.asciz	"[%s] auto(fast) mode to part or full mode\n"
	.size	.L.str.183, 43

	.type	.L.str.184,@object
.L.str.184:
	.asciz	"[%s] update %s buffer to auto_image, complete: %s\n"
	.size	.L.str.184, 51

	.type	.L.str.185,@object
.L.str.185:
	.asciz	"full"
	.size	.L.str.185, 5

	.type	.L.str.186,@object
.L.str.186:
	.asciz	"[%s] transition type = %d, step = %d\n"
	.size	.L.str.186, 38

	.type	.L.str.187,@object
.L.str.187:
	.asciz	"TRANSITION"
	.size	.L.str.187, 11

	.type	.L.str.188,@object
.L.str.188:
	.asciz	"[%s] update lut in lut mode\n"
	.size	.L.str.188, 29

	.type	.L.str.189,@object
.L.str.189:
	.asciz	"ebc"
	.size	.L.str.189, 4

	.type	.L.str.190,@object
.L.str.190:
	.asciz	"ulogo_addr="
	.size	.L.str.190, 12

	.type	.L.str.191,@object
.L.str.191:
	.asciz	"klogo_addr="
	.size	.L.str.191, 12

	.type	.L.str.192,@object
.L.str.192:
	.asciz	"memory-region"
	.size	.L.str.192, 14

	.type	.L.str.193,@object
.L.str.193:
	.asciz	"Couldn't address to resource for reserved memory\n"
	.size	.L.str.193, 50

	.type	.L.str.194,@object
.L.str.194:
	.asciz	"reserved memory not enough, need 0x%x\n"
	.size	.L.str.194, 39

	.type	.L.str.195,@object
.L.str.195:
	.asciz	"Couldn't remap for reserved memory\n"
	.size	.L.str.195, 36

	.type	.L.str.196,@object
.L.str.196:
	.asciz	"ulogo_addr=0x%x"
	.size	.L.str.196, 16

	.type	.L.str.197,@object
.L.str.197:
	.asciz	"have ulogo display, ulogo addr = 0x%x\n"
	.size	.L.str.197, 39

	.type	.L.str.198,@object
.L.str.198:
	.asciz	"malloc ulogo buffer failed\n"
	.size	.L.str.198, 28

	.type	.L.str.199,@object
.L.str.199:
	.asciz	"klogo_addr=0x%x"
	.size	.L.str.199, 16

	.type	.L.str.200,@object
.L.str.200:
	.asciz	"need show klogo, klogo addr = 0x%x\n"
	.size	.L.str.200, 36

	.type	.L.str.201,@object
.L.str.201:
	.asciz	"malloc klogo buffer failed\n"
	.size	.L.str.201, 28

	.type	.L.str.202,@object
.L.str.202:
	.asciz	"no uboot logo, panel init\n"
	.size	.L.str.202, 27

	.type	.L.str.203,@object
.L.str.203:
	.asciz	"ebc_dev_logo"
	.size	.L.str.203, 13

	.type	.L.str.204,@object
.L.str.204:
	.asciz	"ebc_dev_reset"
	.size	.L.str.204, 14

	.type	ebc_misc,@object
	.data
	.p2align	3
ebc_misc:
	.word	243
	.zero	4
	.xword	.L.str.189
	.xword	ebc_ops
	.zero	16
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.hword	0
	.zero	6
	.size	ebc_misc, 80

	.type	waveform_misc,@object
	.p2align	3
waveform_misc:
	.word	244
	.zero	4
	.xword	.L.str.230
	.xword	waveform_ops
	.zero	16
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.hword	0
	.zero	6
	.size	waveform_misc, 80

	.type	transition_lut_misc,@object
	.p2align	3
transition_lut_misc:
	.word	245
	.zero	4
	.xword	.L.str.232
	.xword	transition_lut_ops
	.zero	16
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.hword	0
	.zero	6
	.size	transition_lut_misc, 80

	.type	dev_attr_waveform_version,@object
	.p2align	3
dev_attr_waveform_version:
	.xword	.L.str.234
	.hword	292
	.zero	6
	.xword	waveform_version_read
	.xword	0
	.size	dev_attr_waveform_version, 32

	.type	dev_attr_pmic_name,@object
	.p2align	3
dev_attr_pmic_name:
	.xword	.L.str.235
	.hword	292
	.zero	6
	.xword	pmic_name_read
	.xword	0
	.size	dev_attr_pmic_name, 32

	.type	dev_attr_pmic_temp,@object
	.p2align	3
dev_attr_pmic_temp:
	.xword	.L.str.236
	.hword	292
	.zero	6
	.xword	pmic_temp_read
	.xword	0
	.size	dev_attr_pmic_temp, 32

	.type	dev_attr_pmic_vcom,@object
	.p2align	3
dev_attr_pmic_vcom:
	.xword	.L.str.238
	.hword	420
	.zero	6
	.xword	pmic_vcom_read
	.xword	pmic_vcom_write
	.size	dev_attr_pmic_vcom, 32

	.type	dev_attr_ebc_version,@object
	.p2align	3
dev_attr_ebc_version:
	.xword	.L.str.241
	.hword	292
	.zero	6
	.xword	ebc_version_read
	.xword	0
	.size	dev_attr_ebc_version, 32

	.type	dev_attr_ebc_state,@object
	.p2align	3
dev_attr_ebc_state:
	.xword	.L.str.242
	.hword	292
	.zero	6
	.xword	ebc_state_read
	.xword	0
	.size	dev_attr_ebc_state, 32

	.type	dev_attr_ebc_buf_state,@object
	.p2align	3
dev_attr_ebc_buf_state:
	.xword	.L.str.247
	.hword	420
	.zero	6
	.xword	ebc_buf_state_read
	.xword	ebc_buf_state_write
	.size	dev_attr_ebc_buf_state, 32

	.type	dev_attr_auto_frame_state,@object
	.p2align	3
dev_attr_auto_frame_state:
	.xword	.L.str.262
	.hword	292
	.zero	6
	.xword	auto_frame_state_read
	.xword	0
	.size	dev_attr_auto_frame_state, 32

	.type	dev_attr_ebc_debug_level,@object
	.p2align	3
dev_attr_ebc_debug_level:
	.xword	.L.str.264
	.hword	420
	.zero	6
	.xword	ebc_debug_level_read
	.xword	ebc_debug_level_write
	.size	dev_attr_ebc_debug_level, 32

	.type	ebc_ops,@object
	.section	.rodata,"a",@progbits
	.p2align	3
ebc_ops:
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	ebc_io_ctl
	.xword	ebc_io_ctl
	.xword	0
	.xword	0
	.xword	ebc_open
	.xword	0
	.xword	ebc_release
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.size	ebc_ops, 272

	.type	.L.str.206,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.206:
	.asciz	"%s: argp NULL\n"
	.size	.L.str.206, 15

	.type	.L__func__.ebc_io_ctl,@object
.L__func__.ebc_io_ctl:
	.asciz	"ebc_io_ctl"
	.size	.L__func__.ebc_io_ctl, 11

	.type	.L.str.207,@object
.L.str.207:
	.asciz	"%s\n"
	.size	.L.str.207, 4

	.type	.L.str.208,@object
.L.str.208:
	.asciz	"[%s] EBC_GET_OSD_BUFFER\n"
	.size	.L.str.208, 25

	.type	.L.str.209,@object
.L.str.209:
	.asciz	"IOCTL"
	.size	.L.str.209, 6

	.type	.L.str.210,@object
.L.str.210:
	.asciz	"[%s] EBC_GET_BUFFER\n"
	.size	.L.str.210, 21

	.type	.L.str.211,@object
.L.str.211:
	.asciz	"[%s] EBC_SEND_BUFFER\n"
	.size	.L.str.211, 22

	.type	.L.str.212,@object
.L.str.212:
	.asciz	"[%s] EBC_SEND_OSD_BUFFER\n"
	.size	.L.str.212, 26

	.type	.L.str.213,@object
.L.str.213:
	.asciz	"EBC_GET_BUFFER_INFO failed\n"
	.size	.L.str.213, 28

	.type	.L.str.214,@object
.L.str.214:
	.asciz	"[%s] EBC_FB_BLANK\n"
	.size	.L.str.214, 19

	.type	.L.str.215,@object
.L.str.215:
	.asciz	"[%s] EBC_FB_UNBLANK\n"
	.size	.L.str.215, 21

	.type	.L.str.216,@object
.L.str.216:
	.asciz	"[%s] EBC_BW_REPAIR_SPEED = %d\n"
	.size	.L.str.216, 31

	.type	.L.str.217,@object
.L.str.217:
	.asciz	"[%s] EBC_BW_BALANCE_CTL = %d\n"
	.size	.L.str.217, 30

	.type	.L.str.218,@object
.L.str.218:
	.asciz	"[%s] EBC_BW_GHOST_RM_LEVEL = %d\n"
	.size	.L.str.218, 33

	.type	.L.str.219,@object
.L.str.219:
	.asciz	"[%s] EBC_BW_GHOST_RM_TYPE = %d\n"
	.size	.L.str.219, 32

	.type	.L.str.220,@object
.L.str.220:
	.asciz	"[%s] EBC_SET_TRANSITION_WIDTH = %d\n"
	.size	.L.str.220, 36

	.type	.L.str.221,@object
.L.str.221:
	.asciz	"[%s] EBC_SET_TRANSITION_TYPE = %d\n"
	.size	.L.str.221, 35

	.type	.L.str.222,@object
.L.str.222:
	.asciz	"[%s] EBC_SET_FORCE_TEMPERATURE = %d\n"
	.size	.L.str.222, 37

	.type	.L.str.223,@object
.L.str.223:
	.asciz	"[%s] EBC_ENABLE_WAVEFORM_FIX = %d\n"
	.size	.L.str.223, 35

	.type	.L.str.224,@object
.L.str.224:
	.asciz	"[%s] EBC_SET_REGAL_TYPE = %d\n"
	.size	.L.str.224, 30

	.type	.L.str.225,@object
.L.str.225:
	.asciz	"[%s] EBC_FORCE_FULL_USE_REGAL = %d\n"
	.size	.L.str.225, 36

	.type	.L.str.226,@object
.L.str.226:
	.asciz	"[%s] EBC_ENABLE_OVERLAY, overlay_enable_control = %d\n"
	.size	.L.str.226, 54

	.type	.L.str.227,@object
.L.str.227:
	.asciz	"[%s] EBC_DISABLE_OVERLAY, overlay_enable_control = %d\n"
	.size	.L.str.227, 55

	.type	.L.str.228,@object
.L.str.228:
	.asciz	"[%s] EBC_PEN_PROXIMITY = %d, overlay_enable_control = %d\n"
	.size	.L.str.228, 58

	.type	.L.str.229,@object
.L.str.229:
	.asciz	"%s: unknown cmd\n"
	.size	.L.str.229, 17

	.type	.L.str.230,@object
.L.str.230:
	.asciz	"waveform"
	.size	.L.str.230, 9

	.type	waveform_ops,@object
	.section	.rodata,"a",@progbits
	.p2align	3
waveform_ops:
	.xword	0
	.xword	waveform_llseek
	.xword	waveform_read
	.xword	waveform_write
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	waveform_mmap
	.xword	0
	.xword	waveform_open
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.size	waveform_ops, 272

	.type	.L.str.232,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.232:
	.asciz	"transition_lut"
	.size	.L.str.232, 15

	.type	transition_lut_ops,@object
	.section	.rodata,"a",@progbits
	.p2align	3
transition_lut_ops:
	.xword	0
	.xword	transition_lut_llseek
	.xword	transition_lut_read
	.xword	transition_lut_write
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	transition_lut_mmap
	.xword	0
	.xword	transition_lut_open
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.size	transition_lut_ops, 272

	.type	transition_lut_vm_ops,@object
	.p2align	3
transition_lut_vm_ops:
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	transition_lut_vm_fault
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.size	transition_lut_vm_ops, 112

	.type	.L.str.234,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.234:
	.asciz	"waveform_version"
	.size	.L.str.234, 17

	.type	.L.str.235,@object
.L.str.235:
	.asciz	"pmic_name"
	.size	.L.str.235, 10

	.type	.L.str.236,@object
.L.str.236:
	.asciz	"pmic_temp"
	.size	.L.str.236, 10

	.type	.L.str.237,@object
.L.str.237:
	.asciz	"%d\n"
	.size	.L.str.237, 4

	.type	.L.str.238,@object
.L.str.238:
	.asciz	"pmic_vcom"
	.size	.L.str.238, 10

	.type	.L.str.239,@object
.L.str.239:
	.asciz	"invalid value = %s\n"
	.size	.L.str.239, 20

	.type	.L.str.240,@object
.L.str.240:
	.asciz	"set vcom value failed\n"
	.size	.L.str.240, 23

	.type	.L.str.241,@object
.L.str.241:
	.asciz	"ebc_version"
	.size	.L.str.241, 12

	.type	.L.str.242,@object
.L.str.242:
	.asciz	"ebc_state"
	.size	.L.str.242, 10

	.type	.L.str.243,@object
.L.str.243:
	.asciz	"wake_lock: %d\n"
	.size	.L.str.243, 15

	.type	.L.str.244,@object
.L.str.244:
	.asciz	"app_enable_overlay: %d\n"
	.size	.L.str.244, 24

	.type	.L.str.245,@object
.L.str.245:
	.asciz	"overlay_enable: %d\n"
	.size	.L.str.245, 20

	.type	.L.str.246,@object
.L.str.246:
	.asciz	"auto_refresh_done: %d\n"
	.size	.L.str.246, 23

	.type	.L.str.247,@object
.L.str.247:
	.asciz	"ebc_buf_state"
	.size	.L.str.247, 14

	.type	.L.str.248,@object
.L.str.248:
	.asciz	"603893"
	.size	.L.str.248, 7

	.type	dev_attr_dump_buffer,@object
	.data
	.p2align	3
dev_attr_dump_buffer:
	.xword	.L.str.249
	.hword	128
	.zero	6
	.xword	0
	.xword	dump_buffer_write
	.size	dev_attr_dump_buffer, 32

	.type	dev_attr_force_overlay,@object
	.p2align	3
dev_attr_force_overlay:
	.xword	.L.str.250
	.hword	128
	.zero	6
	.xword	0
	.xword	force_overlay_write
	.size	dev_attr_force_overlay, 32

	.type	dev_attr_wf_data,@object
	.p2align	3
dev_attr_wf_data:
	.xword	.L.str.251
	.hword	128
	.zero	6
	.xword	0
	.xword	wf_data_write
	.size	dev_attr_wf_data, 32

	.type	dev_attr_overlay_wf_data,@object
	.p2align	3
dev_attr_overlay_wf_data:
	.xword	.L.str.255
	.hword	128
	.zero	6
	.xword	0
	.xword	overlay_wf_data_write
	.size	dev_attr_overlay_wf_data, 32

	.type	dev_attr_ori_wf_data,@object
	.p2align	3
dev_attr_ori_wf_data:
	.xword	.L.str.256
	.hword	128
	.zero	6
	.xword	0
	.xword	ori_wf_data_write
	.size	dev_attr_ori_wf_data, 32

	.type	.L.str.249,@object
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.249:
	.asciz	"dump_buffer"
	.size	.L.str.249, 12

	.type	.L.str.250,@object
.L.str.250:
	.asciz	"force_overlay"
	.size	.L.str.250, 14

	.type	.L.str.251,@object
.L.str.251:
	.asciz	"wf_data"
	.size	.L.str.251, 8

	.type	.L.str.252,@object
.L.str.252:
	.asciz	"lutdata: %d frames\n"
	.size	.L.str.252, 20

	.type	.L.str.253,@object
.L.str.253:
	.asciz	"[%d-->%d]: \n"
	.size	.L.str.253, 13

	.type	.L.str.254,@object
.L.str.254:
	.asciz	"\001c\0017%d, "
	.size	.L.str.254, 9

	.type	.L.str.255,@object
.L.str.255:
	.asciz	"overlay_wf_data"
	.size	.L.str.255, 16

	.type	.L.str.256,@object
.L.str.256:
	.asciz	"ori_wf_data"
	.size	.L.str.256, 12

	.type	.L.str.257,@object
.L.str.257:
	.asciz	"malloc wf_table buffer failed\n"
	.size	.L.str.257, 31

	.type	.L.str.258,@object
.L.str.258:
	.asciz	"603893 %d %d"
	.size	.L.str.258, 13

	.type	.L.str.259,@object
.L.str.259:
	.asciz	"%s: wf mode %d on temp %d\n"
	.size	.L.str.259, 27

	.type	.L__func__.ori_wf_data_write,@object
.L__func__.ori_wf_data_write:
	.asciz	"ori_wf_data_write"
	.size	.L__func__.ori_wf_data_write, 18

	.type	.L.str.260,@object
.L.str.260:
	.asciz	"%s: err code\n"
	.size	.L.str.260, 14

	.type	.L.str.261,@object
.L.str.261:
	.asciz	"%s: err lut_type or temp\n"
	.size	.L.str.261, 26

	.type	.L.str.262,@object
.L.str.262:
	.asciz	"auto_frame_state"
	.size	.L.str.262, 17

	.type	.L.str.263,@object
.L.str.263:
	.asciz	"0\n"
	.size	.L.str.263, 3

	.type	.L.str.264,@object
.L.str.264:
	.asciz	"ebc_debug_level"
	.size	.L.str.264, 16

	.type	.L.str.265,@object
.L.str.265:
	.asciz	"device suspend\n"
	.size	.L.str.265, 16

	.type	.L.str.266,@object
.L.str.266:
	.asciz	"device resume\n"
	.size	.L.str.266, 15

	.type	.Lswitch.table.ebc_probe.268,@object
	.section	.rodata,"a",@progbits
	.p2align	2
.Lswitch.table.ebc_probe.268:
	.word	3566
	.word	3576
	.word	3572
	.word	3506
	.word	3326
	.size	.Lswitch.table.ebc_probe.268, 20

	.type	.Lswitch.table.get_ebc_mode_and_fix_buf_mode,@object
	.p2align	2
.Lswitch.table.get_ebc_mode_and_fix_buf_mode:
	.word	12
	.word	13
	.word	14
	.word	12
	.word	14
	.size	.Lswitch.table.get_ebc_mode_and_fix_buf_mode, 20

	.ident	"Android (8508608, based on r450784e) clang version 14.0.7 (https://android.googlesource.com/toolchain/llvm-project 4c603efb0cca074e9238af8b4106c30add4418f6)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym ebc_exit
	.addrsig_sym ebc_init
	.addrsig_sym ebc_probe
	.addrsig_sym ebc_remove
	.addrsig_sym frame_done_callback
	.addrsig_sym ebc_assist_thread
	.addrsig_sym ebc_thread
	.addrsig_sym ebc_delay_power_off
	.addrsig_sym delayed_work_timer_fn
	.addrsig_sym ebc_wake_up_for_ghost_rm_last
	.addrsig_sym ebc_io_ctl
	.addrsig_sym ebc_open
	.addrsig_sym ebc_release
	.addrsig_sym waveform_llseek
	.addrsig_sym waveform_read
	.addrsig_sym waveform_write
	.addrsig_sym waveform_mmap
	.addrsig_sym waveform_open
	.addrsig_sym transition_lut_llseek
	.addrsig_sym transition_lut_read
	.addrsig_sym transition_lut_write
	.addrsig_sym transition_lut_mmap
	.addrsig_sym transition_lut_open
	.addrsig_sym transition_lut_vm_fault
	.addrsig_sym waveform_version_read
	.addrsig_sym pmic_name_read
	.addrsig_sym pmic_temp_read
	.addrsig_sym pmic_vcom_read
	.addrsig_sym pmic_vcom_write
	.addrsig_sym ebc_version_read
	.addrsig_sym ebc_state_read
	.addrsig_sym ebc_buf_state_read
	.addrsig_sym ebc_buf_state_write
	.addrsig_sym dump_buffer_write
	.addrsig_sym force_overlay_write
	.addrsig_sym wf_data_write
	.addrsig_sym overlay_wf_data_write
	.addrsig_sym ori_wf_data_write
	.addrsig_sym auto_frame_state_read
	.addrsig_sym ebc_debug_level_read
	.addrsig_sym ebc_debug_level_write
	.addrsig_sym ebc_suspend
	.addrsig_sym ebc_resume
	.addrsig_sym ebc_driver
	.addrsig_sym __UNIQUE_ID___addressable_ebc_init536
	.addrsig_sym __exitcall_ebc_exit
	.addrsig_sym __UNIQUE_ID_author537
	.addrsig_sym __UNIQUE_ID_description538
	.addrsig_sym __UNIQUE_ID_file539
	.addrsig_sym __UNIQUE_ID_license540
	.addrsig_sym ebc_match
	.addrsig_sym ebc_pm
	.addrsig_sym __cpu_possible_mask
	.addrsig_sym ebc_flip_wq
	.addrsig_sym ebc_assist_finished_flag_sem
	.addrsig_sym cpu_bit_bitmap
	.addrsig_sym ebc_misc
	.addrsig_sym waveform_misc
	.addrsig_sym transition_lut_misc
	.addrsig_sym dev_attr_waveform_version
	.addrsig_sym dev_attr_pmic_name
	.addrsig_sym dev_attr_pmic_temp
	.addrsig_sym dev_attr_pmic_vcom
	.addrsig_sym dev_attr_ebc_version
	.addrsig_sym dev_attr_ebc_state
	.addrsig_sym dev_attr_ebc_buf_state
	.addrsig_sym dev_attr_auto_frame_state
	.addrsig_sym dev_attr_ebc_debug_level
	.addrsig_sym ebc_ops
	.addrsig_sym cpu_hwcaps
	.addrsig_sym gic_nonsecure_priorities
	.addrsig_sym gic_pmr_sync
	.addrsig_sym waveform_ops
	.addrsig_sym transition_lut_ops
	.addrsig_sym transition_lut_vm_ops
	.addrsig_sym dev_attr_dump_buffer
	.addrsig_sym dev_attr_force_overlay
	.addrsig_sym dev_attr_wf_data
	.addrsig_sym dev_attr_overlay_wf_data
	.addrsig_sym dev_attr_ori_wf_data
