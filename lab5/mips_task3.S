/*********************************************************************
* Description:
* This project demonstrates how to program the PIC32 microcontroller so as to show the state of a switch (attached to the RB0 pin) on an LED (attached to the RB8 pin), in real time.
********************************************************************/
#include <xc.h>
#include "configbits.c"
.global main

.data
Num1:
.word 0x0000013f, 0x00000106, 0x0000015b, 0x0000014f, 0x00000166, 0x0000016d, 0x0000017d, 0x00000107, 0x0000017f, 0x0000016f
Num2:
.word 0x0000023f, 0x00000206, 0x0000025b, 0x0000024f, 0x00000266, 0x0000026d, 0x0000027d, 0x00000207, 0x0000027f, 0x0000026f
Num3:
.word 0x0000043f, 0x00000406, 0x0000045b, 0x0000044f, 0x00000466, 0x0000046d, 0x0000047d, 0x00000407, 0x0000047f, 0x0000046f
Num4:
.word 0x0000083f, 0x00000806, 0x0000085b, 0x0000084f, 0x00000866, 0x0000086d, 0x0000087d, 0x00000807, 0x0000087f, 0x0000086f


.text

.ent main
main:

la $24, Num1
la $2, Num2
la $3, Num3
la $4, Num4




la $8, ANSELB
sw $0, 0($8)


la $8, TRISB
ori $9, $0, 0x0000
sw $9, 0($8)// TRISB = 0x0000


la $10, PORTB
la $11, LATB


loopouter:

    addiu $16, $0, 35

    loop1:

        addiu $16, $16, -1
        lw $5, 16($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 4($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop1



     addiu $16, $0, 35
    loop2:
    addiu $16, $16, -1

        lw $5, 0($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 4($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop2

     addiu $16, $0, 35
    loop3:

addiu $16, $16, -1
        lw $5, 8($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 4($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop3


     addiu $16, $0, 35
    loop4:
addiu $16, $16, -1

        lw $5, 4($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 24($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop4
    

     addiu $16, $0, 35
    loop5:
addiu $16, $16, -1

        lw $5, 0($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 24($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop5


     addiu $16, $0, 35
    loop6:
addiu $16, $16, -1

        lw $5, 8($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 24($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop6


     addiu $16, $0, 35
    loop7:
addiu $16, $16, -1

        lw $5, 24($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 16($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop7


     addiu $16, $0, 35
    loop8:
addiu $16, $16, -1

        lw $5, 0($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 16($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        

        
        bne $16, $0,  loop8

     addiu $16, $0, 35    
    loop9:
addiu $16, $16, -1

        lw $5, 8($24)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 16($2)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 0($3)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        lw $5, 8($4)
        sw $5, 0($11)

        lui $25 , 0x0000
        ori $25, $25, 0x46a0
        jal delay

        sw $0, 0($11)
        ori $25, $0, 0x0010
        jal delay


        //

        bne $16, $0,  loop9
    j loopouter





delay:
    for:
        addi $25, $25, -1
        bne $25, $0, for
    jr $31


.end main



