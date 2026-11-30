.text
.globl main
main:
move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 80
li $t4 20
move $s3 $t4
li $t4 0
move $t5 $t4
add $v1 $s3 $t5
move $t4 $v1
move $s3 $t4
li $t4 24
add $v1 $t4 4
move $a0 $v1
jal _halloc
move $s4 $v0
move $t4 $s4
li $t5 12
add $v1 $t5 4
move $a0 $v1
jal _halloc
move $s4 $v0
move $t5 $s4
la $s4 BS_Div
sw $s4 , 0($t4)
la $s4 BS_Print
sw $s4 , 4($t4)
la $s4 BS_Init
sw $s4 , 8($t4)
la $s4 BS_Start
sw $s4 , 12($t4)
la $s4 BS_Search
sw $s4 , 16($t4)
la $s4 BS_Compare
sw $s4 , 20($t4)
li $s4 4
move $t6 $s4
LABEL0:
li $s4 11
sle $v1 $t6 $s4
move $s5 $v1
beqz $s5 LABEL1
add $v1 $t5 $t6
move $s4 $v1
li $s5 0
sw $s5 , 0($s4)
li $s4 4
add $v1 $t6 $s4
move $s5 $v1
move $t6 $s5
b LABEL0
LABEL1:
sw $t4 , 0($t5)
move $t4 $t5
lw $s4 , 0($t4)
lw $t5 , 12($s4)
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
sw $s3 , 4($sp)
jalr $t5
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
move $s4 $v0
move $a0 $s4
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
 subu $sp, $sp, 472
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
li $s3 8
move $s4 $t5
lw $t6 , 0($s4)
lw $s5 , 16($t6)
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
sw $s4 , 0($sp)
sw $s3 , 4($sp)
jalr $s5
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
move $t6 $v0
move $s3 $t6
beqz $s3 LABEL2
li $s3 1
move $s4 $s3
li $s3 0
move $s5 $s3
add $v1 $s4 $s5
move $s3 $v1
move $s4 $s3
move $a0 $s4
jal _print
b LABEL3
LABEL2:
nop
li $s3 0
move $s4 $s3
li $s3 0
move $t6 $s3
add $v1 $s4 $t6
move $s3 $v1
move $s4 $s3
move $a0 $s4
jal _print
LABEL3:
nop
li $s3 19
move $s4 $t5
lw $s5 , 0($s4)
lw $t6 , 16($s5)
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
sw $s4 , 0($sp)
sw $s3 , 4($sp)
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
move $s3 $s5
beqz $s3 LABEL4
li $s3 1
move $s4 $s3
li $s3 0
move $t6 $s3
add $v1 $s4 $t6
move $s3 $v1
move $s4 $s3
move $a0 $s4
jal _print
b LABEL5
LABEL4:
nop
li $s3 0
move $s4 $s3
li $s3 0
move $s5 $s3
add $v1 $s4 $s5
move $s3 $v1
move $s4 $s3
move $a0 $s4
jal _print
LABEL5:
nop
li $s3 20
move $s4 $t5
lw $t6 , 0($s4)
lw $s5 , 16($t6)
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
sw $s4 , 0($sp)
sw $s3 , 4($sp)
jalr $s5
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
move $t6 $v0
move $s3 $t6
beqz $s3 LABEL6
li $s3 1
move $s4 $s3
li $s3 0
move $s5 $s3
add $v1 $s4 $s5
move $s3 $v1
move $s4 $s3
move $a0 $s4
jal _print
b LABEL7
LABEL6:
nop
li $s3 0
move $s4 $s3
li $s3 0
move $t6 $s3
add $v1 $s4 $t6
move $s3 $v1
move $s4 $s3
move $a0 $s4
jal _print
LABEL7:
nop
li $s3 21
move $s4 $t5
lw $s5 , 0($s4)
lw $t6 , 16($s5)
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
sw $s4 , 0($sp)
sw $s3 , 4($sp)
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
move $t6 $s5
beqz $t6 LABEL8
li $s5 1
move $t6 $s5
li $s5 0
move $t7 $s5
add $v1 $t6 $t7
move $s5 $v1
move $s6 $s5
move $a0 $s6
jal _print
b LABEL9
LABEL8:
nop
li $s5 0
move $t7 $s5
li $s5 0
move $s6 $s5
add $v1 $t7 $s6
move $s5 $v1
move $s6 $s5
move $a0 $s6
jal _print
LABEL9:
nop
li $s5 37
move $s6 $t5
lw $t8 , 0($s6)
lw $s7 , 16($t8)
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
sw $s6 , 0($sp)
sw $s5 , 4($sp)
jalr $s7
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
move $t8 $v0
move $s7 $t8
beqz $s7 LABEL10
li $t8 1
move $s7 $t8
li $t8 0
move $t9 $t8
add $v1 $s7 $t9
move $t8 $v1
move $t9 $t8
move $a0 $t9
jal _print
b LABEL11
LABEL10:
nop
li $t8 0
move $t9 $t8
li $t8 0
move $t0 $t8
add $v1 $t9 $t0
move $t8 $v1
move $t0 $t8
move $a0 $t0
jal _print
LABEL11:
nop
li $t8 38
move $t0 $t5
lw $t1 , 0($t0)
lw $s0 , 16($t1)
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
sw $t0 , 0($sp)
sw $t8 , 4($sp)
jalr $s0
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
move $t1 $v0
move $s0 $t1
beqz $s0 LABEL12
li $t1 1
move $s0 $t1
li $t1 0
move $t2 $t1
add $v1 $s0 $t2
move $t1 $v1
move $s1 $t1
move $a0 $s1
jal _print
b LABEL13
LABEL12:
nop
li $t1 0
move $t2 $t1
li $t1 0
move $s1 $t1
add $v1 $t2 $s1
move $t1 $v1
move $s1 $t1
move $a0 $s1
jal _print
LABEL13:
nop
li $t1 39
move $s1 $t5
lw $t3 , 0($s1)
lw $s2 , 16($t3)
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
sw $s1 , 0($sp)
sw $t1 , 4($sp)
jalr $s2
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
move $t3 $v0
move $s2 $t3
beqz $s2 LABEL14
li $t3 1
move $s2 $t3
li $t3 0
move $v0 $t3
sw $v0 , 440($sp)
lw $v1 , 440($sp)
add $v1 $s2 $v1
move $t3 $v1
move $s2 $t3
move $a0 $s2
jal _print
b LABEL15
LABEL14:
nop
li $t3 0
move $s2 $t3
li $t3 0
move $v0 $t3
sw $v0 , 444($sp)
lw $v1 , 444($sp)
add $v1 $s2 $v1
move $t3 $v1
move $s2 $t3
move $a0 $s2
jal _print
LABEL15:
nop
li $t3 50
move $s2 $t5
lw $t5 , 0($s2)
lw $v0 , 16($t5)
sw $v0 , 448($sp)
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
sw $s2 , 0($sp)
sw $t3 , 4($sp)
lw $v1 , 448($sp)
jalr $v1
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
move $t5 $v0
move $s2 $t5
beqz $s2 LABEL16
li $t5 1
move $s2 $t5
li $t5 0
move $v0 $t5
sw $v0 , 452($sp)
lw $v1 , 452($sp)
add $v1 $s2 $v1
move $t5 $v1
move $s2 $t5
move $a0 $s2
jal _print
b LABEL17
LABEL16:
nop
li $t5 0
move $s2 $t5
li $t5 0
move $v0 $t5
sw $v0 , 456($sp)
lw $v1 , 456($sp)
add $v1 $s2 $v1
move $t5 $v1
move $s2 $t5
move $a0 $s2
jal _print
LABEL17:
nop
li $t5 999
move $s2 $t5
move $v0 $s2
lw $s0 , 8($sp)
lw $s1 , 12($sp)
lw $s2 , 16($sp)
lw $s3 , 20($sp)
lw $s4 , 24($sp)
lw $s5 , 28($sp)
lw $s6 , 32($sp)
lw $s7 , 36($sp)
 addu $sp, $sp, 472
 lw $ra ,-4($sp)
 lw $fp ,-8($sp)
 j $ra
.text
.globl BS_Search
BS_Search:
sw $fp,-8($sp)
 move $fp, $sp
 sw $ra ,-4($fp)
 subu $sp, $sp, 196
sw $s0 , 8($sp)
sw $s1 , 12($sp)
sw $s2 , 16($sp)
sw $s3 , 20($sp)
sw $s4 , 24($sp)
sw $s5 , 28($sp)
sw $s6 , 32($sp)
sw $s7 , 36($sp)
lw $s3 , 0($sp)
lw $t5 , 4($sp)
li $t4 0
move $s4 $t4
li $t4 0
move $t6 $t4
move $t4 $t6
lw $s5 , 4($s3)
move $t6 $s5
lw $s5 , 0($t6)
li $t6 4
div $v1 $s5 $t6
move $t7 $v1
move $t6 $t7
move $s6 $t6
move $t6 $s6
li $t7 1
move $t8 $t7
sub $v1 $t6 $t8
move $t7 $v1
move $s7 $t7
move $s6 $s7
li $t7 0
move $t8 $t7
li $t7 1
move $s7 $t7
move $t7 $s7
LABEL19:
move $s7 $t7
beqz $s7 LABEL18
move $s7 $t8
move $t9 $s6
add $v1 $s7 $t9
move $t0 $v1
move $t9 $t0
move $t0 $t9
move $t9 $s3
lw $t1 , 0($t9)
lw $s0 , 0($t1)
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
sw $t9 , 0($sp)
sw $t0 , 4($sp)
jalr $s0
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
move $t1 $v0
move $t0 $t1
lw $s0 , 4($s3)
move $t1 $s0
move $s0 $t0
li $t2 4
mul $v1 $s0 $t2
move $s1 $v1
add $v1 $s1 $t1
move $t2 $v1
lw $s1 , 4($t2)
move $s4 $s1
move $t2 $t5
move $s1 $s4
li $t3 1
move $s2 $t3
sub $v1 $s1 $s2
move $t3 $v1
move $s2 $t3
move $t3 $s2
sle $v1 $t2 $t3
move $s2 $v1
beqz $s2 LABEL22
li $t3 1
move $s2 $t3
b LABEL23
LABEL22:
li $t3 0
move $s2 $t3
b LABEL23
LABEL23:
nop
move $t3 $s2
beqz $t3 LABEL20
move $s2 $t0
li $t3 1
move $v0 $t3
sw $v0 , 160($sp)
lw $v1 , 160($sp)
sub $v1 $s2 $v1
move $t3 $v1
move $s2 $t3
move $s6 $s2
b LABEL21
LABEL20:
nop
move $t3 $t0
li $t0 1
move $s2 $t0
add $v1 $t3 $s2
move $t0 $v1
move $s2 $t0
move $t8 $s2
LABEL21:
nop
move $t0 $s3
lw $s2 , 0($t0)
lw $v0 , 20($s2)
sw $v0 , 164($sp)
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
sw $t0 , 0($sp)
sw $s4 , 4($sp)
sw $t5 , 8($sp)
lw $v1 , 164($sp)
jalr $v1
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
move $s2 $v0
move $t0 $s2
beqz $t0 LABEL24
li $t0 0
move $s2 $t0
move $t7 $s2
b LABEL25
LABEL24:
nop
li $t0 1
move $s2 $t0
move $t7 $s2
LABEL25:
nop
move $t0 $s6
move $s2 $t8
li $v0 1
sw $v0 , 168($sp)
lw $v1 , 168($sp)
move $v0 $v1
sw $v0 , 172($sp)
lw $v1 , 172($sp)
sub $v1 $s2 $v1
move $v0 $v1
sw $v0 , 176($sp)
lw $v1 , 176($sp)
move $s2 $v1
move $v0 $s2
sw $v0 , 180($sp)
lw $v1 , 180($sp)
sle $v1 $t0 $v1
move $s2 $v1
beqz $s2 LABEL28
li $t0 1
move $s2 $t0
b LABEL29
LABEL28:
li $t0 0
move $s2 $t0
b LABEL29
LABEL29:
nop
move $t0 $s2
beqz $t0 LABEL26
li $t0 0
move $s2 $t0
move $t7 $s2
b LABEL27
LABEL26:
nop
li $t0 0
move $s2 $t0
LABEL27:
nop
b LABEL19
LABEL18:
nop
move $t7 $s3
lw $s3 , 0($t7)
lw $s2 , 20($s3)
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
sw $t7 , 0($sp)
sw $s4 , 4($sp)
sw $t5 , 8($sp)
jalr $s2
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
move $s3 $v0
move $s2 $s3
beqz $s2 LABEL30
li $s3 1
move $s2 $s3
move $t4 $s2
b LABEL31
LABEL30:
nop
li $s3 0
move $s2 $s3
move $t4 $s2
LABEL31:
nop
move $s3 $t4
move $v0 $s3
lw $s0 , 8($sp)
lw $s1 , 12($sp)
lw $s2 , 16($sp)
lw $s3 , 20($sp)
lw $s4 , 24($sp)
lw $s5 , 28($sp)
lw $s6 , 32($sp)
lw $s7 , 36($sp)
 addu $sp, $sp, 196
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
move $t4 $s3
li $s3 1
move $t6 $s3
sub $v1 $t4 $t6
move $s3 $v1
move $s5 $s3
move $s3 $s5
LABEL33:
move $t6 $s4
move $s5 $s3
sle $v1 $t6 $s5
move $t7 $v1
beqz $t7 LABEL34
li $s5 1
move $s6 $s5
b LABEL35
LABEL34:
li $s5 0
move $s6 $s5
b LABEL35
LABEL35:
nop
move $s5 $s6
move $t7 $s4
move $s6 $s3
sne $v1 $t7 $s6
move $t8 $v1
beqz $t8 LABEL36
li $s6 1
move $s7 $s6
b LABEL37
LABEL36:
li $s6 0
move $s7 $s6
b LABEL37
LABEL37:
nop
move $s6 $s7
li $t8 0
sne $v1 $s5 $t8
move $s7 $v1
beqz $s7 LABEL38
li $t8 0
sne $v1 $s6 $t8
move $s7 $v1
beqz $s7 LABEL38
li $t8 1
move $s7 $t8
b LABEL39
LABEL38:
li $t8 0
move $s7 $t8
b LABEL39
LABEL39:
nop
move $t8 $s7
beqz $t8 LABEL32
move $s7 $t5
li $t8 1
move $t9 $t8
add $v1 $s7 $t9
move $t8 $v1
move $t9 $t8
move $t5 $t9
move $t8 $s4
li $t9 2
move $t0 $t9
add $v1 $t8 $t0
move $t9 $v1
move $t0 $t9
move $s4 $t0
b LABEL33
LABEL32:
nop
move $s3 $t5
move $v0 $s3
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
move $t4 $s4
move $s4 $s3
li $t6 1
move $s5 $t6
add $v1 $s4 $s5
move $t6 $v1
move $s5 $t6
move $t6 $s5
move $s5 $t5
move $t7 $s3
li $s3 1
move $s6 $s3
sub $v1 $t7 $s6
move $s3 $v1
move $s6 $s3
move $s3 $s6
sle $v1 $s5 $s3
move $s6 $v1
beqz $s6 LABEL42
li $s3 1
move $s6 $s3
b LABEL43
LABEL42:
li $s3 0
move $s6 $s3
b LABEL43
LABEL43:
nop
move $s3 $s6
beqz $s3 LABEL40
li $s3 0
move $s6 $s3
move $t4 $s6
b LABEL41
LABEL40:
nop
move $s3 $t5
move $t5 $t6
li $t6 1
move $s6 $t6
sub $v1 $t5 $s6
move $t6 $v1
move $s6 $t6
move $t6 $s6
sle $v1 $s3 $t6
move $s6 $v1
beqz $s6 LABEL46
li $t6 1
move $s6 $t6
b LABEL47
LABEL46:
li $t6 0
move $s6 $t6
b LABEL47
LABEL47:
nop
move $t6 $s6
li $s6 0
sle $v1 $t6 $s6
move $t8 $v1
beqz $t8 LABEL48
li $s6 1
move $t6 $s6
b LABEL49
LABEL48:
li $s6 0
move $t6 $s6
LABEL49:
nop
move $s6 $t6
beqz $s6 LABEL44
li $t6 0
move $s6 $t6
move $t4 $s6
b LABEL45
LABEL44:
nop
li $t6 1
move $s6 $t6
move $t4 $s6
LABEL45:
nop
LABEL41:
nop
move $t6 $t4
move $v0 $t6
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
move $t5 $t4
LABEL51:
move $t4 $t5
lw $s4 , 8($s3)
move $t6 $s4
sle $v1 $t4 $t6
move $s4 $v1
beqz $s4 LABEL52
li $s4 1
move $s5 $s4
b LABEL53
LABEL52:
li $s4 0
move $s5 $s4
b LABEL53
LABEL53:
nop
move $s4 $s5
move $t6 $t5
lw $s5 , 8($s3)
move $t7 $s5
sne $v1 $t6 $t7
move $s5 $v1
beqz $s5 LABEL54
li $s5 1
move $s6 $s5
b LABEL55
LABEL54:
li $s5 0
move $s6 $s5
b LABEL55
LABEL55:
nop
move $s5 $s6
li $t7 0
sne $v1 $s4 $t7
move $s6 $v1
beqz $s6 LABEL56
li $t7 0
sne $v1 $s5 $t7
move $s6 $v1
beqz $s6 LABEL56
li $t7 1
move $s6 $t7
b LABEL57
LABEL56:
li $t7 0
move $s6 $t7
b LABEL57
LABEL57:
nop
move $t7 $s6
beqz $t7 LABEL50
lw $s6 , 4($s3)
move $t7 $s6
move $s6 $t5
li $t8 4
mul $v1 $s6 $t8
move $s7 $v1
add $v1 $s7 $t7
move $t8 $v1
lw $s7 , 4($t8)
move $a0 $s7
jal _print
move $t8 $t5
li $s7 1
move $t9 $s7
add $v1 $t8 $t9
move $s7 $v1
move $t9 $s7
move $t5 $t9
b LABEL51
LABEL50:
nop
li $t5 9999
move $s7 $t5
li $t5 0
move $t9 $t5
add $v1 $s7 $t9
move $t5 $v1
move $t9 $t5
move $a0 $t9
jal _print
li $t5 0
move $t9 $t5
move $v0 $t9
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
 subu $sp, $sp, 68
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
li $t4 1
add $v1 $t5 $t4
move $s4 $v1
li $t4 4
mul $v1 $s4 $t4
move $t6 $v1
add $v1 $t6 4
move $a0 $v1
jal _halloc
move $t4 $v0
move $s5 $t4
li $t4 4
move $t6 $t4
LABEL58:
li $t4 1
add $v1 $t5 $t4
move $t7 $v1
li $t4 4
mul $v1 $t7 $t4
move $s6 $v1
li $t4 1
sub $v1 $s6 $t4
move $t8 $v1
sle $v1 $t6 $t8
move $t4 $v1
beqz $t4 LABEL59
add $v1 $s5 $t6
move $t4 $v1
li $s7 0
sw $s7 , 0($t4)
li $t8 4
add $v1 $t6 $t8
move $s7 $v1
move $t6 $s7
b LABEL58
LABEL59:
li $t8 4
mul $v1 $t5 $t8
move $t6 $v1
sw $t6 , 0($s5)
sw $s5 , 4($s3)
li $t6 1
move $s5 $t6
lw $t6 , 8($s3)
move $s7 $t6
li $t6 1
move $t8 $t6
add $v1 $s7 $t8
move $t6 $v1
move $t8 $t6
move $t6 $t8
LABEL61:
move $t8 $s5
lw $t9 , 8($s3)
move $t0 $t9
li $t9 1
move $t1 $t9
sub $v1 $t0 $t1
move $t9 $v1
move $s0 $t9
move $t9 $s0
sle $v1 $t8 $t9
move $t1 $v1
beqz $t1 LABEL62
li $t9 1
move $s0 $t9
b LABEL63
LABEL62:
li $t9 0
move $s0 $t9
b LABEL63
LABEL63:
nop
move $t9 $s0
beqz $t9 LABEL60
li $t9 2
move $t1 $t9
move $t9 $s5
mul $v1 $t1 $t9
move $s0 $v1
move $t9 $s0
move $s0 $t9
move $t9 $t6
li $t2 3
move $s1 $t2
sub $v1 $t9 $s1
move $t2 $v1
move $s1 $t2
move $t2 $s1
move $s1 $s5
lw $t3 , 4($s3)
li $s2 4
li $v0 1
sw $v0 , 40($sp)
lw $v1 , 40($sp)
add $v1 $s1 $v1
move $v0 $v1
sw $v0 , 44($sp)
lw $v1 , 44($sp)
mul $v1 $s2 $v1
move $s1 $v1
add $v1 $t3 $s1
move $s2 $v1
move $s1 $s2
move $s2 $s0
move $s0 $t2
add $v1 $s2 $s0
move $t2 $v1
move $s0 $t2
sw $s0 , 0($s1)
move $s0 $s5
li $t2 1
move $v0 $t2
sw $v0 , 48($sp)
lw $v1 , 48($sp)
add $v1 $s0 $v1
move $t2 $v1
move $s0 $t2
move $s5 $s0
move $s0 $t6
li $t2 1
move $v0 $t2
sw $v0 , 52($sp)
lw $v1 , 52($sp)
sub $v1 $s0 $v1
move $t2 $v1
move $s0 $t2
move $t6 $s0
b LABEL61
LABEL60:
nop
li $t6 0
move $s0 $t6
move $v0 $s0
lw $s0 , 8($sp)
lw $s1 , 12($sp)
lw $s2 , 16($sp)
lw $s3 , 20($sp)
lw $s4 , 24($sp)
lw $s5 , 28($sp)
lw $s6 , 32($sp)
lw $s7 , 36($sp)
 addu $sp, $sp, 68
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
