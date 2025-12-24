lui $a1, 0x9830  #msb
ori $a1, $a1, 0x5201   #lsb

ori $s0, $s0, 1
ori $s1, $s1, 10
ori $s2, $s2, 0x000f

ori $t0, $t0, 8

for:
	addi $t0, $t0, -1
	and $t1, $a1, $s2
	srl $a1, $a1, 4
	multu $t1, $s0
	mflo $t1
	addu $t7, $t7, $t1
	multu $s0, $s1
	mflo $s0
	add $t1, $zero, $zero
	bne $t0, $zero, for

