lui $t0, 0x1001
lui $s0, 0x8000

lw $t1, 0($t0)
lw $t2, 4($t0)

and $t3, $s0, $t1    #sign of 1
and $t4, $s0, $t2    #sign of 2
beq $t3, $t4, samesign
bne $t3, $t4, notsamesign

samesign:
	beq $t3, $zero, pos
	
	nege:
		sll $t5, $t1, 1
		sll $t6, $t2, 1
		sub $t7, $t6, $t5
		slt $t8, $t7, $zero
		beq $t8, $zero, firstisgreater 
		j, secondisgreater
	pos:
		sll $t5, $t1, 1
		sll $t6, $t2, 1
		sub $t7, $t6, $t5
		slt $t8, $t7, $zero
		beq $t8, $zero, secondisgreater
		j, firstisgreater

notsamesign:
	beq $t3, $zero, firstisgreater
	beq $t4, $zero, secondisgreater
firstisgreater:
	add $s7, $t1, $zero
	add $s6, $t2, $zero
	sw, $s6, 8($t0)
	sw, $s7, 12($t0)
	j, bye
	
secondisgreater:
	add $s6, $t1, $zero
	add $s7, $t2, $zero
	sw, $s6, 8($t0)
	sw, $s7, 12($t0)
	j, bye
bye:

.data 0x10010000


.word 0x38558645
.word 0x31002567


    
	
	



