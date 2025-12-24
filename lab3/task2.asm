lui $t7, 0x1001       


lw $t0, 0($t7)
lw $t1, 4($t7)
lw $t2, 8($t7)
lw $t3, 12($t7)

ori $s0 , $s0 ,0x0001

nor $t2 , $t2 , $zero
nor $t3 , $t3 , $zero

addi $s1,$t2, 1
addu $s2,$zero,$t3
sltu $s3,$s1,$s0
addu $s2,$s2,$s3

addu $t4,$t0,$s1
addu $t5,$t1,$s2
sltu $t6,$t4,$t0
addu $t5,$t5,$t6

sw $t4, 16($t7)
sw $t5, 20($t7)

.data 0x10010000
.word 0x00155455
.word 0x00523843
.word 0x00155455
.word 0x08254485
