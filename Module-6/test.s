.text
.globl main
main:
move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 80
li $t4 12
add $v1 $t4 4
move $a0 $v1
jal _halloc
move $s3 $v0
move $t4 $s3
li $s3 24
add $v1 $s3 4
move $a0 $v1
jal _halloc
move $t5 $v0
move $s3 $t5
la $s4 BS_Start
sw $s4 , 12($s3)
la $t5 BS_Search
sw $t5 , 16($s3)
la $s4 BS_Print
sw $s4 , 4($s3)
la $t5 BS_Init
sw $t5 , 8($s3)
la $s4 BS_Compare
sw $s4 , 20($s3)
la $t5 BS_Div
sw $t5 , 0($s3)
li $s4 0
sw $s4 , 8($t4)
li $t5 0
sw $t5 , 4($t4)
sw $s3 , 0($t4)
move $s3 $t4
move $t4 $s3
lw $s3 , 0($t4)
lw $s4 , 12($s3)
li $s3 20
li $t5 0
add $v1 $s3 $t5
move $t6 $v1
sw $t0 , 32($sp)
sw $t1 , 36($sp)
sw $t2 , 40($sp)
sw $t3 , 44($sp)
sw $t4 , 48($sp)
sw $t5 , 52($sp)
sw $t6 , 56($sp)
sw $t7 , 60($sp)
sw $t8 , 64($sp)
sw $t9 , 68($sp)
sw $t4 , 0($sp)
sw $t6 , 4($sp)
jalr $s4
lw $t0 , 32($sp)
lw $t1 , 36($sp)
lw $t2 , 40($sp)
lw $t3 , 44($sp)
lw $t4 , 48($sp)
lw $t5 , 52($sp)
lw $t6 , 56($sp)
lw $t7 , 60($sp)
lw $t8 , 64($sp)
lw $t9 , 68($sp)
move $s3 $v0
move $a0 $s3
jal _print
 addu $sp, $sp, 80
 lw $ra ,-4($fp)
j $ra
.text
.globl BS_Start
BS_Start:
sw $fp,-8($sp)
 move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 452
sw $s0 , 8($sp)
sw $s1 , 12($sp)
sw $s2 , 16($sp)
sw $s3 , 20($sp)
sw $s4 , 24($sp)
sw $s5 , 28($sp)
sw $s6 , 32($sp)
sw $s7 , 36($sp)
lw $t5 , 0($sp)
lw $t4 , 4($sp)
move $s3 $t5
lw $s4 , 0($s3)
lw $t6 , 8($s4)
sw $t0 , 40($sp)
sw $t1 , 44($sp)
sw $t2 , 48($sp)
sw $t3 , 52($sp)
sw $t4 , 56($sp)
sw $t5 , 60($sp)
sw $t6 , 64($sp)
sw $t7 , 68($sp)
sw $t8 , 72($sp)
sw $t9 , 76($sp)
sw $s3 , 0($sp)
sw $t4 , 4($sp)
jalr $t6
lw $t0 , 40($sp)
lw $t1 , 44($sp)
lw $t2 , 48($sp)
lw $t3 , 52($sp)
lw $t4 , 56($sp)
lw $t5 , 60($sp)
lw $t6 , 64($sp)
lw $t7 , 68($sp)
lw $t8 , 72($sp)
lw $t9 , 76($sp)
move $s4 $v0
move $s3 $s4
move $s3 $t5
lw $s4 , 0($s3)
lw $s5 , 4($s4)
sw $t0 , 80($sp)
sw $t1 , 84($sp)
sw $t2 , 88($sp)
sw $t3 , 92($sp)
sw $t4 , 96($sp)
sw $t5 , 100($sp)
sw $t6 , 104($sp)
sw $t7 , 108($sp)
sw $t8 , 112($sp)
sw $t9 , 116($sp)
sw $s3 , 0($sp)
jalr $s5
lw $t0 , 80($sp)
lw $t1 , 84($sp)
lw $t2 , 88($sp)
lw $t3 , 92($sp)
lw $t4 , 96($sp)
lw $t5 , 100($sp)
lw $t6 , 104($sp)
lw $t7 , 108($sp)
lw $t8 , 112($sp)
lw $t9 , 116($sp)
move $s4 $v0
move $s3 $s4
move $s3 $t5
lw $s4 , 0($s3)
lw $t6 , 16($s4)
li $s4 8
sw $t0 , 120($sp)
sw $t1 , 124($sp)
sw $t2 , 128($sp)
sw $t3 , 132($sp)
sw $t4 , 136($sp)
sw $t5 , 140($sp)
sw $t6 , 144($sp)
sw $t7 , 148($sp)
sw $t8 , 152($sp)
sw $t9 , 156($sp)
sw $s3 , 0($sp)
sw $s4 , 4($sp)
jalr $t6
lw $t0 , 120($sp)
lw $t1 , 124($sp)
lw $t2 , 128($sp)
lw $t3 , 132($sp)
lw $t4 , 136($sp)
lw $t5 , 140($sp)
lw $t6 , 144($sp)
lw $t7 , 148($sp)
lw $t8 , 152($sp)
lw $t9 , 156($sp)
move $s5 $v0
beqz $s5 L0
nop
li $s3 1
li $s4 0
add $v1 $s3 $s4
move $t6 $v1
move $a0 $t6
jal _print
b L1
L0:
nop
li $s3 0
li $s4 0
add $v1 $s3 $s4
move $s5 $v1
move $a0 $s5
jal _print
L1:
nop
move $s3 $t5
lw $s4 , 0($s3)
lw $t6 , 16($s4)
li $s4 19
sw $t0 , 160($sp)
sw $t1 , 164($sp)
sw $t2 , 168($sp)
sw $t3 , 172($sp)
sw $t4 , 176($sp)
sw $t5 , 180($sp)
sw $t6 , 184($sp)
sw $t7 , 188($sp)
sw $t8 , 192($sp)
sw $t9 , 196($sp)
sw $s3 , 0($sp)
sw $s4 , 4($sp)
jalr $t6
lw $t0 , 160($sp)
lw $t1 , 164($sp)
lw $t2 , 168($sp)
lw $t3 , 172($sp)
lw $t4 , 176($sp)
lw $t5 , 180($sp)
lw $t6 , 184($sp)
lw $t7 , 188($sp)
lw $t8 , 192($sp)
lw $t9 , 196($sp)
move $s5 $v0
beqz $s5 L2
nop
li $s3 1
li $s4 0
add $v1 $s3 $s4
move $t6 $v1
move $a0 $t6
jal _print
b L3
L2:
nop
li $s3 0
li $s4 0
add $v1 $s3 $s4
move $s5 $v1
move $a0 $s5
jal _print
L3:
nop
move $s3 $t5
lw $s4 , 0($s3)
lw $t6 , 16($s4)
li $s4 20
sw $t0 , 200($sp)
sw $t1 , 204($sp)
sw $t2 , 208($sp)
sw $t3 , 212($sp)
sw $t4 , 216($sp)
sw $t5 , 220($sp)
sw $t6 , 224($sp)
sw $t7 , 228($sp)
sw $t8 , 232($sp)
sw $t9 , 236($sp)
sw $s3 , 0($sp)
sw $s4 , 4($sp)
jalr $t6
lw $t0 , 200($sp)
lw $t1 , 204($sp)
lw $t2 , 208($sp)
lw $t3 , 212($sp)
lw $t4 , 216($sp)
lw $t5 , 220($sp)
lw $t6 , 224($sp)
lw $t7 , 228($sp)
lw $t8 , 232($sp)
lw $t9 , 236($sp)
move $s5 $v0
beqz $s5 L4
nop
li $s3 1
li $s4 0
add $v1 $s3 $s4
move $t6 $v1
move $a0 $t6
jal _print
b L5
L4:
nop
li $s3 0
li $s4 0
add $v1 $s3 $s4
move $s5 $v1
move $a0 $s5
jal _print
L5:
nop
move $s3 $t5
lw $s4 , 0($s3)
lw $t6 , 16($s4)
li $s4 21
sw $t0 , 240($sp)
sw $t1 , 244($sp)
sw $t2 , 248($sp)
sw $t3 , 252($sp)
sw $t4 , 256($sp)
sw $t5 , 260($sp)
sw $t6 , 264($sp)
sw $t7 , 268($sp)
sw $t8 , 272($sp)
sw $t9 , 276($sp)
sw $s3 , 0($sp)
sw $s4 , 4($sp)
jalr $t6
lw $t0 , 240($sp)
lw $t1 , 244($sp)
lw $t2 , 248($sp)
lw $t3 , 252($sp)
lw $t4 , 256($sp)
lw $t5 , 260($sp)
lw $t6 , 264($sp)
lw $t7 , 268($sp)
lw $t8 , 272($sp)
lw $t9 , 276($sp)
move $s5 $v0
beqz $s5 L6
nop
li $s3 1
li $s4 0
add $v1 $s3 $s4
move $t6 $v1
move $a0 $t6
jal _print
b L7
L6:
nop
li $s3 0
li $s4 0
add $v1 $s3 $s4
move $s5 $v1
move $a0 $s5
jal _print
L7:
nop
move $s3 $t5
lw $s4 , 0($s3)
lw $t6 , 16($s4)
li $s4 37
sw $t0 , 280($sp)
sw $t1 , 284($sp)
sw $t2 , 288($sp)
sw $t3 , 292($sp)
sw $t4 , 296($sp)
sw $t5 , 300($sp)
sw $t6 , 304($sp)
sw $t7 , 308($sp)
sw $t8 , 312($sp)
sw $t9 , 316($sp)
sw $s3 , 0($sp)
sw $s4 , 4($sp)
jalr $t6
lw $t0 , 280($sp)
lw $t1 , 284($sp)
lw $t2 , 288($sp)
lw $t3 , 292($sp)
lw $t4 , 296($sp)
lw $t5 , 300($sp)
lw $t6 , 304($sp)
lw $t7 , 308($sp)
lw $t8 , 312($sp)
lw $t9 , 316($sp)
move $s5 $v0
beqz $s5 L8
nop
li $s3 1
li $s4 0
add $v1 $s3 $s4
move $t6 $v1
move $a0 $t6
jal _print
b L9
L8:
nop
li $s3 0
li $s4 0
add $v1 $s3 $s4
move $s5 $v1
move $a0 $s5
jal _print
L9:
nop
move $s4 $t5
lw $t6 , 0($s4)
lw $s5 , 16($t6)
li $t6 38
sw $t0 , 320($sp)
sw $t1 , 324($sp)
sw $t2 , 328($sp)
sw $t3 , 332($sp)
sw $t4 , 336($sp)
sw $t5 , 340($sp)
sw $t6 , 344($sp)
sw $t7 , 348($sp)
sw $t8 , 352($sp)
sw $t9 , 356($sp)
sw $s4 , 0($sp)
sw $t6 , 4($sp)
jalr $s5
lw $t0 , 320($sp)
lw $t1 , 324($sp)
lw $t2 , 328($sp)
lw $t3 , 332($sp)
lw $t4 , 336($sp)
lw $t5 , 340($sp)
lw $t6 , 344($sp)
lw $t7 , 348($sp)
lw $t8 , 352($sp)
lw $t9 , 356($sp)
move $t7 $v0
beqz $t7 L10
nop
li $t6 1
li $s6 0
add $v1 $t6 $s6
move $t7 $v1
move $a0 $t7
jal _print
b L11
L10:
nop
li $s6 0
li $t7 0
add $v1 $s6 $t7
move $t8 $v1
move $a0 $t8
jal _print
L11:
nop
move $t7 $t5
lw $s7 , 0($t7)
lw $t8 , 16($s7)
li $s7 39
sw $t0 , 360($sp)
sw $t1 , 364($sp)
sw $t2 , 368($sp)
sw $t3 , 372($sp)
sw $t4 , 376($sp)
sw $t5 , 380($sp)
sw $t6 , 384($sp)
sw $t7 , 388($sp)
sw $t8 , 392($sp)
sw $t9 , 396($sp)
sw $t7 , 0($sp)
sw $s7 , 4($sp)
jalr $t8
lw $t0 , 360($sp)
lw $t1 , 364($sp)
lw $t2 , 368($sp)
lw $t3 , 372($sp)
lw $t4 , 376($sp)
lw $t5 , 380($sp)
lw $t6 , 384($sp)
lw $t7 , 388($sp)
lw $t8 , 392($sp)
lw $t9 , 396($sp)
move $t9 $v0
beqz $t9 L12
nop
li $s7 1
li $t9 0
add $v1 $s7 $t9
move $t0 $v1
move $a0 $t0
jal _print
b L13
L12:
nop
li $t9 0
li $t0 0
add $v1 $t9 $t0
move $t1 $v1
move $a0 $t1
jal _print
L13:
nop
move $t0 $t5
lw $t5 , 0($t0)
lw $s0 , 16($t5)
li $t5 50
sw $t0 , 400($sp)
sw $t1 , 404($sp)
sw $t2 , 408($sp)
sw $t3 , 412($sp)
sw $t4 , 416($sp)
sw $t5 , 420($sp)
sw $t6 , 424($sp)
sw $t7 , 428($sp)
sw $t8 , 432($sp)
sw $t9 , 436($sp)
sw $t0 , 0($sp)
sw $t5 , 4($sp)
jalr $s0
lw $t0 , 400($sp)
lw $t1 , 404($sp)
lw $t2 , 408($sp)
lw $t3 , 412($sp)
lw $t4 , 416($sp)
lw $t5 , 420($sp)
lw $t6 , 424($sp)
lw $t7 , 428($sp)
lw $t8 , 432($sp)
lw $t9 , 436($sp)
move $t1 $v0
beqz $t1 L14
nop
li $t5 1
li $t1 0
add $v1 $t5 $t1
move $t2 $v1
move $a0 $t2
jal _print
b L15
L14:
nop
li $t1 0
li $s1 0
add $v1 $t1 $s1
move $t2 $v1
move $a0 $t2
jal _print
L15:
nop
li $s1 999
move $v0 $s1
lw $s0 , 8($sp)
lw $s1 , 12($sp)
lw $s2 , 16($sp)
lw $s3 , 20($sp)
lw $s4 , 24($sp)
lw $s5 , 28($sp)
lw $s6 , 32($sp)
lw $s7 , 36($sp)
 addu $sp, $sp, 452
 lw $ra ,-4($sp)
 lw $fp ,-8($sp)
 j $ra
.text
.globl BS_Search
BS_Search:
sw $fp,-8($sp)
 move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 172
sw $s0 , 8($sp)
sw $s1 , 12($sp)
sw $s2 , 16($sp)
sw $s3 , 20($sp)
sw $s4 , 24($sp)
sw $s5 , 28($sp)
sw $s6 , 32($sp)
sw $s7 , 36($sp)
lw $t5 , 0($sp)
lw $s4 , 4($sp)
li $t4 0
move $t6 $t4
li $t4 0
move $s5 $t4
lw $t4 , 4($t5)
move $t7 $t4
lw $t4 , 0($t7)
move $s6 $t4
li $t4 1
sub $v1 $s6 $t4
move $t7 $v1
move $s6 $t7
li $t4 0
move $t7 $t4
li $t4 1
move $t8 $t4
L16:
nop
beqz $t8 L17
add $v1 $t7 $s6
move $t4 $v1
move $s7 $t4
move $t4 $t5
lw $t9 , 0($t4)
lw $t0 , 0($t9)
sw $t0 , 40($sp)
sw $t1 , 44($sp)
sw $t2 , 48($sp)
sw $t3 , 52($sp)
sw $t4 , 56($sp)
sw $t5 , 60($sp)
sw $t6 , 64($sp)
sw $t7 , 68($sp)
sw $t8 , 72($sp)
sw $t9 , 76($sp)
sw $t4 , 0($sp)
sw $s7 , 4($sp)
jalr $t0
lw $t0 , 40($sp)
lw $t1 , 44($sp)
lw $t2 , 48($sp)
lw $t3 , 52($sp)
lw $t4 , 56($sp)
lw $t5 , 60($sp)
lw $t6 , 64($sp)
lw $t7 , 68($sp)
lw $t8 , 72($sp)
lw $t9 , 76($sp)
move $t9 $v0
move $s7 $t9
lw $t9 , 4($t5)
move $t0 $t9
move $t9 $s7
li $t1 0
li $s0 1
sub $v1 $t1 $s0
move $t2 $v1
sle $v1 $t2 $t9
move $s0 $v1
lw $s1 , 0($t0)
sle $v1 $t9 $s1
move $t2 $v1
mul $v1 $s0 $t2
move $s1 $v1
beqz $s1 L18
li $t2 4
mul $v1 $t9 $t2
move $s1 $v1
li $t2 4
add $v1 $s1 $t2
move $t3 $v1
add $v1 $t0 $t3
move $t2 $v1
lw $s3 , 0($t2)
b L19
L18:
nop
L19:
nop
move $t6 $s3
li $t2 1
sub $v1 $t6 $t2
move $s2 $v1
sle $v1 $s4 $s2
move $t2 $v1
beqz $t2 L20
nop
li $t2 1
sub $v1 $s7 $t2
move $t3 $v1
move $s6 $t3
b L21
L20:
nop
li $t2 1
add $v1 $s7 $t2
move $s2 $v1
move $t7 $s2
L21:
nop
move $t2 $t5
lw $t3 , 0($t2)
lw $s2 , 20($t3)
sw $t0 , 80($sp)
sw $t1 , 84($sp)
sw $t2 , 88($sp)
sw $t3 , 92($sp)
sw $t4 , 96($sp)
sw $t5 , 100($sp)
sw $t6 , 104($sp)
sw $t7 , 108($sp)
sw $t8 , 112($sp)
sw $t9 , 116($sp)
sw $t2 , 0($sp)
sw $t6 , 4($sp)
sw $s4 , 8($sp)
jalr $s2
lw $t0 , 80($sp)
lw $t1 , 84($sp)
lw $t2 , 88($sp)
lw $t3 , 92($sp)
lw $t4 , 96($sp)
lw $t5 , 100($sp)
lw $t6 , 104($sp)
lw $t7 , 108($sp)
lw $t8 , 112($sp)
lw $t9 , 116($sp)
move $t3 $v0
beqz $t3 L22
nop
li $s2 0
move $t8 $s2
b L23
L22:
nop
li $t3 1
move $t8 $t3
L23:
nop
li $s2 1
sub $v1 $t7 $s2
move $t3 $v1
sle $v1 $s6 $t3
move $s2 $v1
beqz $s2 L24
nop
li $t3 0
move $t8 $t3
b L25
L24:
nop
li $s2 0
move $t3 $s2
L25:
nop
b L16
L17:
nop
move $t8 $t5
lw $t5 , 0($t8)
lw $t3 , 20($t5)
sw $t0 , 120($sp)
sw $t1 , 124($sp)
sw $t2 , 128($sp)
sw $t3 , 132($sp)
sw $t4 , 136($sp)
sw $t5 , 140($sp)
sw $t6 , 144($sp)
sw $t7 , 148($sp)
sw $t8 , 152($sp)
sw $t9 , 156($sp)
sw $t8 , 0($sp)
sw $t6 , 4($sp)
sw $s4 , 8($sp)
jalr $t3
lw $t0 , 120($sp)
lw $t1 , 124($sp)
lw $t2 , 128($sp)
lw $t3 , 132($sp)
lw $t4 , 136($sp)
lw $t5 , 140($sp)
lw $t6 , 144($sp)
lw $t7 , 148($sp)
lw $t8 , 152($sp)
lw $t9 , 156($sp)
move $t5 $v0
beqz $t5 L26
nop
li $t5 1
move $s5 $t5
b L27
L26:
nop
li $t5 0
move $s5 $t5
L27:
nop
move $v0 $s5
lw $s0 , 8($sp)
lw $s1 , 12($sp)
lw $s2 , 16($sp)
lw $s3 , 20($sp)
lw $s4 , 24($sp)
lw $s5 , 28($sp)
lw $s6 , 32($sp)
lw $s7 , 36($sp)
 addu $sp, $sp, 172
 lw $ra ,-4($sp)
 lw $fp ,-8($sp)
 j $ra
.text
.globl BS_Div
BS_Div:
sw $fp,-8($sp)
 move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 52
sw $s0 , 8($sp)
sw $s1 , 12($sp)
sw $s2 , 16($sp)
sw $s3 , 20($sp)
sw $s4 , 24($sp)
sw $s5 , 28($sp)
sw $s6 , 32($sp)
sw $s7 , 36($sp)
lw $s3 , 4($sp)
li $t4 0
move $t5 $t4
li $t4 0
move $s4 $t4
li $t4 1
sub $v1 $s3 $t4
move $t6 $v1
move $t4 $t6
L28:
nop
li $s5 1
sub $v1 $t4 $s5
move $t6 $v1
sle $v1 $s4 $t6
move $s5 $v1
beqz $s5 L29
li $t6 1
add $v1 $t5 $t6
move $s5 $v1
move $t5 $s5
li $t6 2
add $v1 $s4 $t6
move $s5 $v1
move $s4 $s5
b L28
L29:
nop
move $v0 $t5
lw $s0 , 8($sp)
lw $s1 , 12($sp)
lw $s2 , 16($sp)
lw $s3 , 20($sp)
lw $s4 , 24($sp)
lw $s5 , 28($sp)
lw $s6 , 32($sp)
lw $s7 , 36($sp)
 addu $sp, $sp, 52
 lw $ra ,-4($sp)
 lw $fp ,-8($sp)
 j $ra
.text
.globl BS_Compare
BS_Compare:
sw $fp,-8($sp)
 move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 56
sw $s0 , 12($sp)
sw $s1 , 16($sp)
sw $s2 , 20($sp)
sw $s3 , 24($sp)
sw $s4 , 28($sp)
sw $s5 , 32($sp)
sw $s6 , 36($sp)
sw $s7 , 40($sp)
lw $t5 , 4($sp)
lw $s3 , 8($sp)
li $t4 0
move $s4 $t4
li $t4 1
add $v1 $s3 $t4
move $t6 $v1
move $t4 $t6
li $s5 1
sub $v1 $s3 $s5
move $t6 $v1
sle $v1 $t5 $t6
move $s5 $v1
beqz $s5 L30
nop
li $t6 0
move $s4 $t6
b L31
L30:
nop
li $s5 1
li $t6 1
sub $v1 $t4 $t6
move $t7 $v1
sle $v1 $t5 $t7
move $t6 $v1
sub $v1 $s5 $t6
move $s6 $v1
beqz $s6 L32
nop
li $t6 0
move $s4 $t6
b L33
L32:
nop
li $t6 1
move $s4 $t6
L33:
nop
L31:
nop
move $v0 $s4
lw $s0 , 12($sp)
lw $s1 , 16($sp)
lw $s2 , 20($sp)
lw $s3 , 24($sp)
lw $s4 , 28($sp)
lw $s5 , 32($sp)
lw $s6 , 36($sp)
lw $s7 , 40($sp)
 addu $sp, $sp, 56
 lw $ra ,-4($sp)
 lw $fp ,-8($sp)
 j $ra
.text
.globl BS_Print
BS_Print:
sw $fp,-8($sp)
 move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 48
sw $s0 , 4($sp)
sw $s1 , 8($sp)
sw $s2 , 12($sp)
sw $s3 , 16($sp)
sw $s4 , 20($sp)
sw $s5 , 24($sp)
sw $s6 , 28($sp)
sw $s7 , 32($sp)
lw $s3 , 0($sp)
li $t4 1
move $s4 $t4
L34:
nop
lw $t4 , 8($s3)
li $t6 1
sub $v1 $t4 $t6
move $s5 $v1
sle $v1 $s4 $s5
move $t6 $v1
beqz $t6 L35
lw $s5 , 4($s3)
move $t6 $s5
move $s5 $s4
li $t7 0
li $s6 1
sub $v1 $t7 $s6
move $t8 $v1
sle $v1 $t8 $s5
move $s6 $v1
lw $s7 , 0($t6)
sle $v1 $s5 $s7
move $t8 $v1
mul $v1 $s6 $t8
move $s7 $v1
beqz $s7 L36
li $t8 4
mul $v1 $s5 $t8
move $s7 $v1
li $t8 4
add $v1 $s7 $t8
move $t9 $v1
add $v1 $t6 $t9
move $t8 $v1
lw $t5 , 0($t8)
b L37
L36:
nop
L37:
nop
move $a0 $t5
jal _print
li $t8 1
add $v1 $s4 $t8
move $t9 $v1
move $s4 $t9
b L34
L35:
nop
li $s4 9999
li $t8 0
add $v1 $s4 $t8
move $t9 $v1
move $a0 $t9
jal _print
li $t8 0
move $v0 $t8
lw $s0 , 4($sp)
lw $s1 , 8($sp)
lw $s2 , 12($sp)
lw $s3 , 16($sp)
lw $s4 , 20($sp)
lw $s5 , 24($sp)
lw $s6 , 28($sp)
lw $s7 , 32($sp)
 addu $sp, $sp, 48
 lw $ra ,-4($sp)
 lw $fp ,-8($sp)
 j $ra
.text
.globl BS_Init
BS_Init:
sw $fp,-8($sp)
 move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 52
sw $s0 , 8($sp)
sw $s1 , 12($sp)
sw $s2 , 16($sp)
sw $s3 , 20($sp)
sw $s4 , 24($sp)
sw $s5 , 28($sp)
sw $s6 , 32($sp)
sw $s7 , 36($sp)
lw $s3 , 0($sp)
lw $t4 , 4($sp)
sw $t4 , 8($s3)
move $t5 $t4
li $t4 4
mul $v1 $t5 $t4
move $s4 $v1
li $t4 4
add $v1 $s4 $t4
move $t6 $v1
add $v1 $t6 4
move $a0 $v1
jal _halloc
move $t4 $v0
move $s5 $t4
sw $t5 , 0($s5)
li $t4 4
move $t6 $t4
L38:
li $t4 4
mul $v1 $t5 $t4
move $t7 $v1
li $t4 4
add $v1 $t7 $t4
move $s6 $v1
sle $v1 $t6 $s6
move $t4 $v1
beqz $t4 L39
add $v1 $s5 $t6
move $t4 $v1
li $s6 0
sw $s6 , 0($t4)
li $s6 4
add $v1 $t6 $s6
move $t8 $v1
move $t6 $t8
b L38
L39:
nop
sw $s5 , 4($s3)
li $t6 1
move $s5 $t6
lw $t6 , 8($s3)
li $s6 1
add $v1 $t6 $s6
move $s7 $v1
move $s6 $s7
L40:
nop
lw $t8 , 8($s3)
li $s7 1
sub $v1 $t8 $s7
move $t9 $v1
sle $v1 $s5 $t9
move $s7 $v1
beqz $s7 L41
li $s7 2
mul $v1 $s7 $s5
move $t9 $v1
move $s7 $t9
li $t9 3
sub $v1 $s6 $t9
move $t0 $v1
move $t9 $t0
lw $t0 , 4($s3)
move $t1 $s5
li $s0 0
li $t2 1
sub $v1 $s0 $t2
move $s1 $v1
sle $v1 $s1 $t1
move $t2 $v1
lw $s1 , 0($t0)
sle $v1 $t1 $s1
move $t3 $v1
mul $v1 $t2 $t3
move $s1 $v1
beqz $s1 L42
li $s1 4
li $s2 4
mul $v1 $s2 $t1
move $t3 $v1
add $v1 $s1 $t3
move $s2 $v1
add $v1 $t0 $s2
move $t3 $v1
add $v1 $s7 $t9
move $s2 $v1
sw $s2 , 0($t3)
b L43
L42:
nop
L43:
nop
li $t9 1
add $v1 $s5 $t9
move $s2 $v1
move $s5 $s2
li $t9 1
sub $v1 $s6 $t9
move $s2 $v1
move $s6 $s2
b L40
L41:
nop
li $s6 0
move $v0 $s6
lw $s0 , 8($sp)
lw $s1 , 12($sp)
lw $s2 , 16($sp)
lw $s3 , 20($sp)
lw $s4 , 24($sp)
lw $s5 , 28($sp)
lw $s6 , 32($sp)
lw $s7 , 36($sp)
 addu $sp, $sp, 52
 lw $ra ,-4($sp)
 lw $fp ,-8($sp)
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
newl:	.asciiz "\n"
.data
	.align 0
str_er:	.asciiz "ERROR: abnormal termination\n"
