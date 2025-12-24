lui $t7, 0x1001       


lw $t0, 0($t7)
lw $t1, 4($t7)
lw $t2, 8($t7)
lw $t3, 12($t7)

addu $t4,$t0,$t2
addu $t5,$t1,$t3
sltu $t6,$t4,$t0
addu $t5,$t5,$t6

sw $t4, 16($t7)
sw $t5, 20($t7)

.data 0x10010000
.word 0xffffffff
.word 0x00000000
.word 0x00000002
.word 0x00000000
