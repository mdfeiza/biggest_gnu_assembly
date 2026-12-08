	# This program runs in linux it reauires gnu assembler and linker
	# you can debug it or view step by step executing with GDB (GNU debugger).
	# save it as "biggest.s" assemble it with gnu assembler as follows
	# write in terminal withou quotation mark "as -g -o biggest.o biggest.s"
	# then link it by: "ld -o biggest biggest.o"
	# execute it by: " ./biggest"
	# verify the return value by " echo $? "

	
        .global _start
	.section .data
number:
	.quad 7
numbers:
	.quad 23, 24, 25, 26,27, 96, 42

	.section .text
_start:
	movq number, %rcx
	movq $numbers, %rbx
	movq $0x00, %rdi

grab:
	movq (%rbx), %rax
	cmp %rdi, %rax
	jbe control
	movq %rax, %rdi
control:
	addq $8, %rbx
	dec %rcx
	jnz grab

	movq $0x3c , %rax
	syscall
	
