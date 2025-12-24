
lui $t6, 0xff00
ori $t6, $t6, 0x0000
ori $t0, $t0, 32

for:
	addi $t0, $t0, -1
	andi $t7, $t6, 0x00000001
	xor $s0, $t7, $zero
	add $t8, $t8, $s0
	srl $t6, $t6, 1
	bne $t0, $zero, for
	
