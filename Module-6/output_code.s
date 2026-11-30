.text
	.globl main
main:
	move $fp, $sp
	sw $ra, -4($fp)
	subu $sp, $sp, 76
	li $s7, 12
	move $a0 $s7
	jal _halloc
	move $s6, $v0
	move $s7, $s6
	li $s6, 24
	move $a0 $s6
	jal _halloc
	move $s5, $v0
	move $s6, $s5
	la $s5, BS_Start
	sw $s5, 12($s6)
	la $s5, BS_Search
	sw $s5, 16($s6)
	la $s5, BS_Print
	sw $s5, 4($s6)
	la $s5, BS_Init
	sw $s5, 8($s6)
	la $s5, BS_Compare
	sw $s5, 20($s6)
	la $s5, BS_Div
	sw $s5, 0($s6)
	li $s5, 0
	sw $s5, 8($s7)
	li $s5, 0
	sw $s5, 4($s7)
	sw $s6, 0($s7)
	move $s6, $s7
	move $s7, $s6
	lw $s6, 0($s7)
	lw $s5, 12($s6)
	li $s6, 20
	li $s4, 0
	add $s3, $s6, $s4
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s3
	jalr $s5
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s6, $v0
	move $a0, $s6
	jal _print
	addu $sp, $sp, 76
	lw $ra, -4($fp)
	j $ra
	
	.text
	.globl BS_Start
	
BS_Start:
	sw $fp, -8($sp)
	move $fp, $sp
	sw $ra, -4($fp)
	subu $sp, $sp, 80
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sw $s7, 28($sp)
	move $s6, $a0
	move $s7, $a1
	move $s5, $s6
	lw $s4, 0($s5)
	lw $s3, 8($s4)
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s5
	move $a1, $s7
	jalr $s3
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s4, $v0
	move $s7, $s4
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 4($s5)
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s5, $v0
	move $s7, $s5
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 16($s5)
	li $s5, 8
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s5
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s3, $v0
	beqz $s3, L0
	nop
	li $s7, 1
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
	b L1
L0:
	nop
	li $s7, 0
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
L1:
	nop
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 16($s5)
	li $s5, 19
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s5
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s3, $v0
	beqz $s3, L2
	nop
	li $s7, 1
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
	b L3
L2:
	nop
	li $s7, 0
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
L3:
	nop
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 16($s5)
	li $s5, 20
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s5
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s3, $v0
	beqz $s3, L4
	nop
	li $s7, 1
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
	b L5
L4:
	nop
	li $s7, 0
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
L5:
	nop
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 16($s5)
	li $s5, 21
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s5
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s3, $v0
	beqz $s3, L6
	nop
	li $s7, 1
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
	b L7
L6:
	nop
	li $s7, 0
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
L7:
	nop
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 16($s5)
	li $s5, 37
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s5
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s3, $v0
	beqz $s3, L8
	nop
	li $s7, 1
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
	b L9
L8:
	nop
	li $s7, 0
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
L9:
	nop
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 16($s5)
	li $s5, 38
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s5
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s3, $v0
	beqz $s3, L10
	nop
	li $s7, 1
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
	b L11
L10:
	nop
	li $s7, 0
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
L11:
	nop
	move $s7, $s6
	lw $s5, 0($s7)
	lw $s4, 16($s5)
	li $s5, 39
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s5
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s3, $v0
	beqz $s3, L12
	nop
	li $s7, 1
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
	b L13
L12:
	nop
	li $s7, 0
	li $s5, 0
	add $s4, $s7, $s5
	move $a0, $s4
	jal _print
L13:
	nop
	move $s7, $s6
	lw $s6, 0($s7)
	lw $s5, 16($s6)
	li $s6, 50
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s6
	jalr $s5
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s4, $v0
	beqz $s4, L14
	nop
	li $s7, 1
	li $s6, 0
	add $s5, $s7, $s6
	move $a0, $s5
	jal _print
	b L15
L14:
	nop
	li $s7, 0
	li $s6, 0
	add $s5, $s7, $s6
	move $a0, $s5
	jal _print
L15:
	nop
	li $s7, 999
	move $v0, $s7
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	addu $sp, $sp, 80
	lw $ra, -4($fp)
	lw $fp, -8($sp)
	j $ra
	
	.text
	.globl BS_Search
	
BS_Search:
	sw $fp, -8($sp)
	move $fp, $sp
	sw $ra, -4($fp)
	subu $sp, $sp, 80
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sw $s7, 28($sp)
	move $s5, $a0
	move $s6, $a1
	li $s4, 0
	move $s3, $s4
	li $s4, 0
	move $s2, $s4
	lw $s4, 4($s5)
	move $s1, $s4
	lw $s4, 0($s1)
	move $s1, $s4
	li $s4, 1
	sub $s0, $s1, $s4
	move $s1, $s0
	li $s4, 0
	move $s0, $s4
	li $s4, 1
	move $t9, $s4
L16:
	nop
	beqz $t9, L17
	add $s4, $s0, $s1
	move $t8, $s4
	move $s4, $s5
	lw $t7, 0($s4)
	lw $t6, 0($t7)
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s4
	move $a1, $t8
	jalr $t6
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $t7, $v0
	move $t8, $t7
	lw $s4, 4($s5)
	move $t7, $s4
	move $s4, $t8
	li $t6, 0
	li $t5, 1
	sub $t4, $t6, $t5
	sle $t6, $t4, $s4
	lw $t5, 0($t7)
	sle $t4, $s4, $t5
	mul $t5, $t6, $t4
	beqz $t5, L18
	li $t6, 4
	mul $t5, $s4, $t6
	li $s4, 4
	add $t6, $t5, $s4
	add $s4, $t7, $t6
	lw $s7, 0($s4)
	b L19
L18:
	nop
L19:
	nop
	move $s3, $s7
	li $s4, 1
	sub $t7, $s3, $s4
	sle $s4, $s6, $t7
	beqz $s4, L20
	nop
	li $s4, 1
	sub $t7, $t8, $s4
	move $s1, $t7
	b L21
L20:
	nop
	li $s4, 1
	add $t7, $t8, $s4
	move $s0, $t7
L21:
	nop
	move $s4, $s5
	lw $t8, 0($s4)
	lw $t7, 20($t8)
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s4
	move $a1, $s3
	move $a2, $s6
	jalr $t7
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $t8, $v0
	beqz $t8, L22
	nop
	li $s4, 0
	move $t9, $s4
	b L23
L22:
	nop
	li $s4, 1
	move $t9, $s4
L23:
	nop
	li $s4, 1
	sub $t8, $s0, $s4
	sle $s4, $s1, $t8
	beqz $s4, L24
	nop
	li $s4, 0
	move $t9, $s4
	b L25
L24:
	nop
	li $s4, 0
	move $t8, $s4
L25:
	nop
	b L16
L17:
	nop
	move $s7, $s5
	lw $s5, 0($s7)
	lw $s4, 20($s5)
	sw $t0, 32($sp)
	sw $t1, 36($sp)
	sw $t2, 40($sp)
	sw $t3, 44($sp)
	sw $t4, 48($sp)
	sw $t5, 52($sp)
	sw $t6, 56($sp)
	sw $t7, 60($sp)
	sw $t8, 64($sp)
	sw $t9, 68($sp)
	move $a0, $s7
	move $a1, $s3
	move $a2, $s6
	jalr $s4
	lw $t0, 32($sp)
	lw $t1, 36($sp)
	lw $t2, 40($sp)
	lw $t3, 44($sp)
	lw $t4, 48($sp)
	lw $t5, 52($sp)
	lw $t6, 56($sp)
	lw $t7, 60($sp)
	lw $t8, 64($sp)
	lw $t9, 68($sp)
	move $s5, $v0
	beqz $s5, L26
	nop
	li $s7, 1
	move $s2, $s7
	b L27
L26:
	nop
	li $s7, 0
	move $s2, $s7
L27:
	nop
	move $v0, $s2
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	addu $sp, $sp, 80
	lw $ra, -4($fp)
	lw $fp, -8($sp)
	j $ra
	
	.text
	.globl BS_Div
	
BS_Div:
	sw $fp, -8($sp)
	move $fp, $sp
	sw $ra, -4($fp)
	subu $sp, $sp, 80
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sw $s7, 28($sp)
	move $s7, $a1
	li $s6, 0
	move $s5, $s6
	li $s6, 0
	move $s4, $s6
	li $s6, 1
	sub $s3, $s7, $s6
	move $s7, $s3
L28:
	nop
	li $s6, 1
	sub $s3, $s7, $s6
	sle $s6, $s4, $s3
	beqz $s6, L29
	li $s6, 1
	add $s3, $s5, $s6
	move $s5, $s3
	li $s6, 2
	add $s3, $s4, $s6
	move $s4, $s3
	b L28
L29:
	nop
	move $v0, $s5
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	addu $sp, $sp, 80
	lw $ra, -4($fp)
	lw $fp, -8($sp)
	j $ra
	
	.text
	.globl BS_Compare
	
BS_Compare:
	sw $fp, -8($sp)
	move $fp, $sp
	sw $ra, -4($fp)
	subu $sp, $sp, 80
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sw $s7, 28($sp)
	move $s6, $a1
	move $s7, $a2
	li $s5, 0
	move $s4, $s5
	li $s5, 1
	add $s3, $s7, $s5
	move $s5, $s3
	li $s3, 1
	sub $s2, $s7, $s3
	sle $s7, $s6, $s2
	beqz $s7, L30
	nop
	li $s7, 0
	move $s4, $s7
	b L31
L30:
	nop
	li $s7, 1
	li $s3, 1
	sub $s2, $s5, $s3
	sle $s5, $s6, $s2
	sub $s6, $s7, $s5
	beqz $s6, L32
	nop
	li $s7, 0
	move $s4, $s7
	b L33
L32:
	nop
	li $s7, 1
	move $s4, $s7
L33:
	nop
L31:
	nop
	move $v0, $s4
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	addu $sp, $sp, 80
	lw $ra, -4($fp)
	lw $fp, -8($sp)
	j $ra
	
	.text
	.globl BS_Print
	
BS_Print:
	sw $fp, -8($sp)
	move $fp, $sp
	sw $ra, -4($fp)
	subu $sp, $sp, 80
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sw $s7, 28($sp)
	move $s5, $a0
	li $s6, 1
	move $s4, $s6
L34:
	nop
	lw $s6, 8($s5)
	li $s3, 1
	sub $s2, $s6, $s3
	sle $s6, $s4, $s2
	beqz $s6, L35
	lw $s6, 4($s5)
	move $s3, $s6
	move $s6, $s4
	li $s2, 0
	li $s1, 1
	sub $s0, $s2, $s1
	sle $s2, $s0, $s6
	lw $s1, 0($s3)
	sle $s0, $s6, $s1
	mul $s1, $s2, $s0
	beqz $s1, L36
	li $s2, 4
	mul $s1, $s6, $s2
	li $s6, 4
	add $s2, $s1, $s6
	add $s6, $s3, $s2
	lw $s7, 0($s6)
	b L37
L36:
	nop
L37:
	nop
	move $a0, $s7
	jal _print
	li $s6, 1
	add $s3, $s4, $s6
	move $s4, $s3
	b L34
L35:
	nop
	li $s7, 9999
	li $s6, 0
	add $s5, $s7, $s6
	move $a0, $s5
	jal _print
	li $s7, 0
	move $v0, $s7
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	addu $sp, $sp, 80
	lw $ra, -4($fp)
	lw $fp, -8($sp)
	j $ra
	
	.text
	.globl BS_Init
	
BS_Init:
	sw $fp, -8($sp)
	move $fp, $sp
	sw $ra, -4($fp)
	subu $sp, $sp, 80
	sw $s0, 0($sp)
	sw $s1, 4($sp)
	sw $s2, 8($sp)
	sw $s3, 12($sp)
	sw $s4, 16($sp)
	sw $s5, 20($sp)
	sw $s6, 24($sp)
	sw $s7, 28($sp)
	move $s6, $a0
	move $s7, $a1
	sw $s7, 8($s6)
	move $s5, $s7
	li $s7, 4
	mul $s4, $s5, $s7
	li $s7, 4
	add $s3, $s4, $s7
	move $a0 $s3
	jal _halloc
	move $s7, $v0
	move $s4, $s7
	sw $s5, 0($s4)
	li $s7, 4
	move $s3, $s7
L38:
	li $s7, 4
	mul $s2, $s5, $s7
	li $s7, 4
	add $s1, $s2, $s7
	sle $s7, $s3, $s1
	beqz $s7, L39
	add $s7, $s4, $s3
	li $s2, 0
	sw $s2, 0($s7)
	li $s7, 4
	add $s2, $s3, $s7
	move $s3, $s2
	b L38
L39:
	nop
	sw $s4, 4($s6)
	li $s7, 1
	move $s5, $s7
	lw $s7, 8($s6)
	li $s4, 1
	add $s3, $s7, $s4
	move $s7, $s3
L40:
	nop
	lw $s4, 8($s6)
	li $s3, 1
	sub $s2, $s4, $s3
	sle $s4, $s5, $s2
	beqz $s4, L41
	li $s4, 2
	mul $s3, $s4, $s5
	move $s4, $s3
	li $s3, 3
	sub $s2, $s7, $s3
	move $s3, $s2
	lw $s2, 4($s6)
	move $s1, $s5
	li $s0, 0
	li $t9, 1
	sub $t8, $s0, $t9
	sle $s0, $t8, $s1
	lw $t9, 0($s2)
	sle $t8, $s1, $t9
	mul $t9, $s0, $t8
	beqz $t9, L42
	li $s0, 4
	li $t9, 4
	mul $t8, $t9, $s1
	add $s1, $s0, $t8
	add $s0, $s2, $s1
	add $s2, $s4, $s3
	sw $s2, 0($s0)
	b L43
L42:
	nop
L43:
	nop
	li $s4, 1
	add $s3, $s5, $s4
	move $s5, $s3
	li $s4, 1
	sub $s3, $s7, $s4
	move $s7, $s3
	b L40
L41:
	nop
	li $s7, 0
	move $v0, $s7
	lw $s0, 0($sp)
	lw $s1, 4($sp)
	lw $s2, 8($sp)
	lw $s3, 12($sp)
	lw $s4, 16($sp)
	lw $s5, 20($sp)
	lw $s6, 24($sp)
	lw $s7, 28($sp)
	addu $sp, $sp, 80
	lw $ra, -4($fp)
	lw $fp, -8($sp)
	j $ra
	
	.text
	.globl _halloc
	
_halloc:
	li $v0, 9
	syscall
	j $ra
	
	.text
	.globl _print
	
_print:
	li $v0, 1
	syscall
	la $a0, newl
	li $v0, 4
	syscall
	j $ra
	
	.data
	.align 0
newl: .asciiz "\n"
	.data
	.align 0
str_er:	.asciiz "ERROR: abnormal termination\n"