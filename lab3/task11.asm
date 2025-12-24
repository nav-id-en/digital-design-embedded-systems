lui $s6, 0xcccc
ori $s6, $s6, 0xdddd


ori $t0, $t0, 32
lui, $t5, 0x8000

for:
	addi $t0, $t0, -1
	srl $fp, $fp, 1
	and $t1, $t5, $s6
	addu $fp, $fp, $t1
	sll $s6, $s6, 1
	add $t1, $zero, $zero
	bne $t0, $zero, for

