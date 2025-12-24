ori $t1, $t1 0    #a
ori $t2, $t1, 1    #b

lui $8, 0x0000
ori $8, $8, 0x0014

while: 
	addi $t0, $t0, -1
	addu $t3, $t1, $t2
	add $t1, $t2, $zero
	add $t2, $t3, $zero
	bne $t0, $zero, while
add $s2, $t3, $zero



