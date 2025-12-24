#include <xc.h>
#include "configbits.c"
.global main

.data
Num:
.word 0x0000003f, 0x00000006, 0x0000005b, 0x0000004f, 0x00000066, 0x0000006d, 0x0000007d, 0x00000007, 0x0000007f, 0x0000006f

.text

.ent main
main:

la s0, Num

la $8, ANSELB
sw $0, 0($8)// ANSELB = 0x0000


la $8, TRISB
ori $9, $0, 0x0000
sw $9, 0($8)// TRISB = 0x0000

la t0, LATB

    lui t1,0
    ori s5,s5,1
    lui t4,0
    add s1,s0,$0
    add s2,s0,$0
    add s3,s0,$0
    add s4,s0,$0

    loop:
    
        lw t3, 0(s1) # load digit 1
        addi t3,t3,0x0100
        sw t3, 0(t0)

        lui a0 , 0x0000
        ori a0, a0, 0x46a0
        jal delay

        sw $0, 0(t0)
        ori a0, $0, 0x0010
        jal delay

        //
            
        lw t3, 0(s2) # load digit 2
        addi t3,t3,0x0200
        sw t3, 0(t0)

        lui a0 , 0x0000
        ori a0, a0, 0x46a0
        jal delay

        sw $0, 0(t0)
        ori a0, $0, 0x0010
        jal delay

        //
            
        lw t3, 0(s3) # load digit 3
        addi t3,t3,0x0400
        sw t3, 0(t0)

        lui a0 , 0x0000
        ori a0, a0, 0x46a0
        jal delay

        sw $0, 0(t0)
        ori a0, $0, 0x0010
        jal delay

        //
            
        lw t3, 0(s4) # load digit 4
        addi t3,t3,0x0800
        sw t3, 0(t0)

        lui a0 , 0x0000
        ori a0, a0, 0x46a0
        jal delay

        sw $0, 0(t0)
        ori a0, $0, 0x0010
        jal delay

        //


        addi t1,t1,1
        bne t1,s5,dont
        addiu t4,t4,1
        ori t6,$0,6000
	lui t1,0
        bne t4,t6,dont_reset
        ori t4,$0,0
        dont_reset:

        or t5,t4,$0
        addiu t6,$0,10
        
        div		t5, t6
        mflo	t5
        mfhi	s1
        
        div		t5, t6		
        mflo	t5			
        mfhi	s2

        div		t5, t6		
        mflo	t5		
        mfhi	s3

        div		t5, t6	
        mflo	t5		
        mfhi	s4

        sll s1,s1,2
        sll s2,s2,2
        sll s3,s3,2
        sll s4,s4,2
        addu s1,s1,s0
        addu s2,s2,s0
        addu s3,s3,s0
        addu s4,s4,s0

        dont:
        j loop


delay:
    for:
        addi a0, a0, -1
        bne a0, $0, for
    jr $31


.end main