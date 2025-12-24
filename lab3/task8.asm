lui $a1, 0x0000
ori $a1, $a1, 0x1524

ori $s1, $s1, 10

ori $t0, $t0, 8

for:
	srl $t7, $t7, 4
	addi $t0, $t0, -1
	div $a1, $s1
	mflo $a1 
	mfhi $t1
	sll $t1, $t1, 28
	addu $t7, $t7, $t1
	bne $t0, $zero, for

