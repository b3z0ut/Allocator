	.file	"myalloc.c"
	.text
.Ltext0:
	.file 0 "/home/amrj/Desktop/ind/os/allocator" "myalloc.c"
	.local	head
	.comm	head,8,8
	.local	endOfSegment
	.comm	endOfSegment,8,8
	.globl	myalloc
	.type	myalloc, @function
myalloc:
.LFB6:
	.file 1 "myalloc.c"
	.loc 1 27 24
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	movl	%edi, -36(%rbp)
	.loc 1 28 13
	movq	head(%rip), %rax
	.loc 1 28 7
	testq	%rax, %rax
	jne	.L2
	.loc 1 30 16
	movl	-36(%rbp), %eax
	addl	$7, %eax
	.loc 1 30 14
	andl	$-8, %eax
	movl	%eax, -36(%rbp)
	.loc 1 31 25
	movl	-36(%rbp), %eax
	cltq
	movq	%rax, %rdi
	call	sbrk
	.loc 1 31 14 discriminator 1
	movq	%rax, head(%rip)
	.loc 1 32 13
	movq	head(%rip), %rax
	.loc 1 32 22
	movl	-36(%rbp), %edx
	movl	%edx, (%rax)
	.loc 1 33 13
	movq	head(%rip), %rax
	.loc 1 33 16
	movl	(%rax), %edx
	.loc 1 33 13
	movq	head(%rip), %rax
	.loc 1 33 22
	orl	$1, %edx
	movl	%edx, (%rax)
	.loc 1 34 24
	movq	head(%rip), %rdx
	movl	-36(%rbp), %eax
	cltq
	addq	%rdx, %rax
	.loc 1 34 22
	movq	%rax, endOfSegment(%rip)
	.loc 1 35 16
	movq	head(%rip), %rax
	jmp	.L3
.L2:
	.loc 1 37 13
	movq	head(%rip), %rax
	movq	%rax, -8(%rbp)
	.loc 1 38 10
	jmp	.L4
.L7:
	.loc 1 39 20
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 39 26
	andl	$1, %eax
	.loc 1 39 11
	testl	%eax, %eax
	je	.L5
	.loc 1 39 55 discriminator 1
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 39 61 discriminator 1
	xorl	$1, %eax
	.loc 1 39 44 discriminator 1
	cmpl	%eax, -36(%rbp)
	jg	.L5
	.loc 1 40 23
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 40 15
	cmpl	%eax, -36(%rbp)
	jge	.L6
.LBB2:
	.loc 1 42 35
	movl	-36(%rbp), %eax
	movslq	%eax, %rdx
	.loc 1 42 25
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, -24(%rbp)
	.loc 1 43 42
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 43 48
	subl	-36(%rbp), %eax
	movl	%eax, %edx
	.loc 1 43 33
	movq	-24(%rbp), %rax
	movl	%edx, (%rax)
	.loc 1 44 27
	movq	-24(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 44 33
	orl	$1, %eax
	movl	%eax, %edx
	movq	-24(%rbp), %rax
	movl	%edx, (%rax)
.L6:
.LBE2:
	.loc 1 46 26
	movq	-8(%rbp), %rax
	movl	-36(%rbp), %edx
	movl	%edx, (%rax)
	.loc 1 47 20
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	.loc 1 47 26
	xorl	$1, %eax
	movl	%eax, %edx
	movq	-8(%rbp), %rax
	movl	%edx, (%rax)
	.loc 1 48 20
	movq	-8(%rbp), %rax
	jmp	.L3
.L5:
	.loc 1 50 48
	movq	-8(%rbp), %rax
	movl	(%rax), %eax
	cltq
	.loc 1 50 14
	addq	%rax, -8(%rbp)
.L4:
	.loc 1 38 16
	movq	endOfSegment(%rip), %rax
	cmpq	%rax, -8(%rbp)
	jb	.L7
	.loc 1 54 22
	movl	-36(%rbp), %eax
	cltq
	movq	%rax, %rdi
	call	sbrk
	movq	%rax, -16(%rbp)
	.loc 1 55 18
	movq	endOfSegment(%rip), %rax
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	salq	$3, %rdx
	addq	%rdx, %rax
	movq	%rax, endOfSegment(%rip)
	.loc 1 57 12
	movq	-16(%rbp), %rax
.L3:
	.loc 1 58 1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	myalloc, .-myalloc
	.section	.rodata
	.align 8
.LC0:
	.string	"Not contiguos:\nshould: %d\nmalloced: %d\n"
.LC1:
	.string	"wrong position"
	.text
	.globl	main
	.type	main, @function
main:
.LFB7:
	.loc 1 61 11
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	.loc 1 63 14
	movq	$0, -8(%rbp)
	.loc 1 64 13
	movl	$75, -20(%rbp)
.LBB3:
	.loc 1 65 17
	movl	$0, -12(%rbp)
	.loc 1 65 9
	jmp	.L9
.L15:
.LBB4:
	.loc 1 66 22
	movl	-20(%rbp), %eax
	sall	$2, %eax
	movl	%eax, %edi
	call	myalloc
	movq	%rax, -48(%rbp)
	.loc 1 67 15
	cmpl	$0, -12(%rbp)
	jne	.L10
	.loc 1 68 24
	movq	head(%rip), %rax
	.loc 1 68 22
	movq	%rax, -8(%rbp)
	jmp	.L11
.L10:
	.loc 1 70 25
	movl	-20(%rbp), %eax
	cltq
	salq	$2, %rax
	addq	$7, %rax
	andq	$-8, %rax
	movq	%rax, %rdx
	.loc 1 70 22
	movq	-8(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, -8(%rbp)
	.loc 1 71 28
	movq	-48(%rbp), %rax
	.loc 1 71 19
	cmpq	%rax, -8(%rbp)
	je	.L11
.LBB5:
	.loc 1 72 35
	movq	head(%rip), %rax
	.loc 1 72 33
	movq	-48(%rbp), %rdx
	subq	%rax, %rdx
	movq	%rdx, %rax
	sarq	$2, %rax
	.loc 1 72 25
	movl	%eax, -52(%rbp)
	.loc 1 73 81
	movq	head(%rip), %rax
	movq	%rax, %rdx
	.loc 1 73 21
	movq	-8(%rbp), %rax
	subq	%rdx, %rax
	movq	%rax, %rcx
	movl	-52(%rbp), %eax
	movl	%eax, %edx
	movq	%rcx, %rsi
	movl	$.LC0, %edi
	movl	$0, %eax
	call	printf
.L12:
	.loc 1 74 26
	jmp	.L12
.L11:
.LBE5:
.LBB6:
	.loc 1 77 21
	movl	$0, -16(%rbp)
	.loc 1 77 13
	jmp	.L13
.L14:
	.loc 1 78 18
	movl	-16(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	movq	-48(%rbp), %rax
	addq	%rdx, %rax
	.loc 1 78 26
	movl	-16(%rbp), %edx
	addl	$1, %edx
	.loc 1 78 22
	movl	%edx, (%rax)
	.loc 1 77 37 discriminator 3
	addl	$1, -16(%rbp)
.L13:
	.loc 1 77 30 discriminator 1
	movl	-16(%rbp), %eax
	cmpl	-20(%rbp), %eax
	jl	.L14
.LBE6:
.LBE4:
	.loc 1 65 33 discriminator 2
	addl	$1, -12(%rbp)
.L9:
	.loc 1 65 26 discriminator 1
	movl	-12(%rbp), %eax
	cmpl	-20(%rbp), %eax
	jl	.L15
.LBE3:
	.loc 1 81 22
	movl	$4, %edi
	call	myalloc
	movq	%rax, -32(%rbp)
	.loc 1 83 36
	movq	head(%rip), %rax
	.loc 1 83 48
	movl	-20(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	.loc 1 83 14
	movq	%rax, -40(%rbp)
	.loc 1 84 28
	movq	-32(%rbp), %rax
	.loc 1 84 11
	cmpq	%rax, -40(%rbp)
	je	.L16
	.loc 1 85 13
	movl	$.LC1, %edi
	call	puts
.L17:
	.loc 1 86 18
	jmp	.L17
.L16:
	.loc 1 89 12
	movl	$0, %eax
	.loc 1 90 1
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	main, .-main
.Letext0:
	.file 2 "/usr/include/bits/types.h"
	.file 3 "/usr/include/unistd.h"
	.file 4 "/usr/include/stdio.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x29b
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x9
	.long	.LASF29
	.byte	0x1d
	.long	.LASF0
	.long	.LASF1
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.long	.Ldebug_line0
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.long	.LASF2
	.uleb128 0x1
	.byte	0x4
	.byte	0x7
	.long	.LASF3
	.uleb128 0xa
	.byte	0x8
	.uleb128 0x1
	.byte	0x1
	.byte	0x8
	.long	.LASF4
	.uleb128 0x1
	.byte	0x2
	.byte	0x7
	.long	.LASF5
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.long	.LASF6
	.uleb128 0x1
	.byte	0x2
	.byte	0x5
	.long	.LASF7
	.uleb128 0xb
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.long	.LASF8
	.uleb128 0x1
	.byte	0x1
	.byte	0x6
	.long	.LASF9
	.uleb128 0xc
	.long	0x68
	.uleb128 0x5
	.long	.LASF10
	.byte	0x2
	.byte	0xcf
	.byte	0x19
	.long	0x61
	.uleb128 0x6
	.long	0x6f
	.uleb128 0xd
	.long	.LASF11
	.byte	0x3
	.value	0x10b
	.byte	0x14
	.long	0x74
	.uleb128 0x1
	.byte	0x8
	.byte	0x5
	.long	.LASF12
	.uleb128 0x1
	.byte	0x8
	.byte	0x7
	.long	.LASF13
	.uleb128 0x5
	.long	.LASF14
	.byte	0x1
	.byte	0xf
	.byte	0x10
	.long	0xac
	.uleb128 0x1
	.byte	0x8
	.byte	0x4
	.long	.LASF15
	.uleb128 0xe
	.byte	0x8
	.byte	0x1
	.byte	0x11
	.byte	0x5
	.long	0xd3
	.uleb128 0xf
	.long	.LASF16
	.byte	0x1
	.byte	0x12
	.byte	0xd
	.long	0x5a
	.uleb128 0x10
	.string	"x"
	.byte	0x1
	.byte	0x13
	.byte	0x10
	.long	0xa0
	.byte	0
	.uleb128 0x11
	.long	.LASF30
	.byte	0x8
	.byte	0x1
	.byte	0x10
	.byte	0x8
	.long	0xec
	.uleb128 0x12
	.string	"s"
	.byte	0x1
	.byte	0x14
	.byte	0x6
	.long	0xb3
	.byte	0
	.byte	0
	.uleb128 0x5
	.long	.LASF17
	.byte	0x1
	.byte	0x17
	.byte	0x1e
	.long	0xd3
	.uleb128 0x2
	.long	.LASF18
	.byte	0x19
	.byte	0x10
	.long	0x10d
	.uleb128 0x9
	.byte	0x3
	.quad	head
	.uleb128 0x6
	.long	0xec
	.uleb128 0x2
	.long	.LASF19
	.byte	0x1a
	.byte	0x10
	.long	0x10d
	.uleb128 0x9
	.byte	0x3
	.quad	endOfSegment
	.uleb128 0x7
	.long	.LASF20
	.byte	0x4
	.value	0x16b
	.byte	0xc
	.long	0x5a
	.long	0x13f
	.uleb128 0x8
	.long	0x80
	.uleb128 0x13
	.byte	0
	.uleb128 0x7
	.long	.LASF21
	.byte	0x3
	.value	0x434
	.byte	0xe
	.long	0x3c
	.long	0x156
	.uleb128 0x8
	.long	0x85
	.byte	0
	.uleb128 0x14
	.long	.LASF25
	.byte	0x1
	.byte	0x3d
	.byte	0x5
	.long	0x5a
	.quad	.LFB7
	.quad	.LFE7-.LFB7
	.uleb128 0x1
	.byte	0x9c
	.long	0x22f
	.uleb128 0x2
	.long	.LASF22
	.byte	0x3f
	.byte	0xe
	.long	0x61
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x3
	.string	"sz"
	.byte	0x40
	.byte	0xd
	.long	0x5a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.uleb128 0x2
	.long	.LASF23
	.byte	0x51
	.byte	0xe
	.long	0x22f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x2
	.long	.LASF24
	.byte	0x53
	.byte	0xe
	.long	0x61
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x4
	.quad	.LBB3
	.quad	.LBE3-.LBB3
	.uleb128 0x3
	.string	"i"
	.byte	0x41
	.byte	0x11
	.long	0x5a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x4
	.quad	.LBB4
	.quad	.LBE4-.LBB4
	.uleb128 0x3
	.string	"x"
	.byte	0x42
	.byte	0x12
	.long	0x22f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x15
	.quad	.LBB5
	.quad	.LBE5-.LBB5
	.long	0x20e
	.uleb128 0x3
	.string	"tmp"
	.byte	0x48
	.byte	0x19
	.long	0x5a
	.uleb128 0x3
	.byte	0x91
	.sleb128 -68
	.byte	0
	.uleb128 0x4
	.quad	.LBB6
	.quad	.LBE6-.LBB6
	.uleb128 0x3
	.string	"i"
	.byte	0x4d
	.byte	0x15
	.long	0x5a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x6
	.long	0x5a
	.uleb128 0x16
	.long	.LASF26
	.byte	0x1
	.byte	0x1b
	.byte	0x7
	.long	0x3c
	.quad	.LFB6
	.quad	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x17
	.long	.LASF16
	.byte	0x1
	.byte	0x1b
	.byte	0x13
	.long	0x5a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -52
	.uleb128 0x2
	.long	.LASF22
	.byte	0x25
	.byte	0xd
	.long	0x10d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x2
	.long	.LASF27
	.byte	0x36
	.byte	0xd
	.long	0x10d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x4
	.quad	.LBB2
	.quad	.LBE2-.LBB2
	.uleb128 0x2
	.long	.LASF28
	.byte	0x2a
	.byte	0x19
	.long	0x10d
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x17
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",@progbits
	.long	0x2c
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x8
	.byte	0
	.value	0
	.value	0
	.quad	.Ltext0
	.quad	.Letext0-.Ltext0
	.quad	0
	.quad	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF22:
	.string	"curr"
.LASF10:
	.string	"__intptr_t"
.LASF20:
	.string	"printf"
.LASF16:
	.string	"size"
.LASF26:
	.string	"myalloc"
.LASF2:
	.string	"long unsigned int"
.LASF5:
	.string	"short unsigned int"
.LASF4:
	.string	"unsigned char"
.LASF15:
	.string	"double"
.LASF29:
	.string	"GNU C17 14.2.1 20250110 (Red Hat 14.2.1-7) -mtune=generic -march=x86-64 -g"
.LASF18:
	.string	"head"
.LASF25:
	.string	"main"
.LASF11:
	.string	"intptr_t"
.LASF3:
	.string	"unsigned int"
.LASF19:
	.string	"endOfSegment"
.LASF13:
	.string	"long long unsigned int"
.LASF27:
	.string	"newBrk"
.LASF21:
	.string	"sbrk"
.LASF12:
	.string	"long long int"
.LASF14:
	.string	"allign"
.LASF9:
	.string	"char"
.LASF28:
	.string	"atBreak"
.LASF7:
	.string	"short int"
.LASF23:
	.string	"where"
.LASF30:
	.string	"Header_struct"
.LASF24:
	.string	"should_be_at"
.LASF8:
	.string	"long int"
.LASF6:
	.string	"signed char"
.LASF17:
	.string	"Header"
	.section	.debug_line_str,"MS",@progbits,1
.LASF0:
	.string	"myalloc.c"
.LASF1:
	.string	"/home/amrj/Desktop/ind/os/allocator"
	.ident	"GCC: (GNU) 14.2.1 20250110 (Red Hat 14.2.1-7)"
	.section	.note.GNU-stack,"",@progbits
