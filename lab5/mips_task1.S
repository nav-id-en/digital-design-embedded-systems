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



la $8, ANSELB// Now $8 contains the memory address of ANSELB (which is 0xbf88_6100 as the datasheet asserts), so now we can edit the ANSELB.
sw $0, 0($8)// ANSELB = 0x0000


la $8, TRISB
ori $9, $0, 0x0000
sw $9, 0($8)// TRISB = 0x0000


la $10, PORTB
la $11, LATB
loop:
    lw $5, 16($24)  // 4 in digit 1
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   

    lw $5, 0($24)    // 0 in digit 1
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   


    lw $5, 8($24)     // 2 in digit 1
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   

        lw $5, 4($24)
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   


        lw $5, 0($24)
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   


    lw $5, 8($24)
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   


        lw $5, 24($24)
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   


    lw $5, 0($24)
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay


    //   

        lw $5, 8($24)
    sw $5, 0($11)

    lui $25 , 0x4c
    ori $25, $25, 0x4b40
    jal delay

    j loop


delay:
    for:
        addi $25, $25, -1
        bne $25, $0, for
    jr $31


.end main



