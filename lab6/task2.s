#include <xc.h>

//You cannot use sp as a general purpose register.

#define TIMER_PERIOD (20000)	// maximum value is 65535, actual rate is 5,000,000/TIMER_PERIOD

#define CT_INT_ON (1)
#define CT_INT_PRIOR_3 (3)

.global main

.data

seg:
.word 0x0000, 0x0000, 0x0000, 0x0000 
//    seg1, seg2, seg3, seg4
InterruptCounter:
.word 0x0000
Keypad_LUT:
.word 1, 2, 3, 0x80000add,0x80000cab,
      4, 5, 6, 0x80000acc,0x80000def,
      7, 8, 9, 0x80000dac,0x80000ded,
      0x80000fff, 0, 0x80000bbb, 0x80000aaa, 0x80000eff
Num1:
.word 0x106, 0x15B, 0x14F, 0x122, 0x140,   # Row1: 1, 2, 3, +, -
     0x166, 0x16D, 0x17D, 0x123, 0x112,   # Row2: 4, 5, 6, x, /
     0x107, 0x17F, 0x16F, 0x180, 0x100,   # Row3: 7, 8, 9, ., del
     0x139, 0x13F, 0x10F, 0x177, 0x148,   # Row4: (, 0, ), a, =
Num2:
.word 0x206, 0x25B, 0x24F, 0x222, 0x240,   # Row1: 1, 2, 3, +, -
     0x266, 0x26D, 0x27D, 0x223, 0x212,   # Row2: 4, 5, 6, x, /
     0x207, 0x27F, 0x26F, 0x280, 0x200,   # Row3: 7, 8, 9, ., del
     0x239, 0x23F, 0x20F, 0x277, 0x248,   # Row4: (, 0, ), a, =
Num3:
.word 0x406, 0x45B, 0x44F, 0x422, 0x440,   # Row1: 1, 2, 3, +, -
     0x466, 0x46D, 0x47D, 0x423, 0x412,   # Row2: 4, 5, 6, x, /
     0x407, 0x47F, 0x46F, 0x480, 0x400,   # Row3: 7, 8, 9, ., del
     0x439, 0x43F, 0x40F, 0x477, 0x448,   # Row4: (, 0, ), a, =
Num4:
.word 0x0806, 0x085B, 0x084F, 0x0822, 0x0840,   # Row1: 1, 2, 3, +, -
     0x0866, 0x086D, 0x087D, 0x0823, 0x0812,   # Row2: 4, 5, 6, x, /
     0x0807, 0x087F, 0x086F, 0x0880, 0x0800,   # Row3: 7, 8, 9, ., del
     0x0839, 0x083F, 0x080F, 0x0877, 0x0848,   # Row4: (, 0, ), a, =


.text
   
.ent main 
main:

jal InterruptSetup

la $25, Keypad_LUT
la $2, Num1
la $3, Num2
la $4, Num3
la $5, Num4

la $8, ANSELB
sw $0, 0($8)

la $8, TRISB
sw $0, 0($8)

la $8, LATB
sw $0, 0($8)

la $9, ANSELA
sw $0, 0($9)

la $9, TRISA
ori $10, $0, 0xffff
sw $10, 0($9)

la $9, PORTA



// display HEL0 on 7-segments

la $11, seg



// do nothing anymore

ori $12, $0, 0x0001
ori $16, $0, 0x0001


sll $12, $12, 12

lui $15, 0x0001
ori $20, $0, 0x0020
ori $23, $0, 5





for:

    forrow:
        ori $6, $0, $0
        ori $27, $0, 10000  \\4ms
        jal delay

        lw $14, 0($8)
        andi $14, $14, 0xffff
        or $14, $12, $14
        sw $14, 0($8)
        forcol:
            ori $27, $0, 10000  \\4ms
            jal delay

            lw $17, 0($9)
            bne $17, $16, notdetected
            add $21, $19, $0
            add $22, $18, $0
            addi $6, $6, 1   \\flag of detection
            addi $7, $7, 1  \\state of circuit

            ori $27, $0, 10000  \\4ms
            jal delay

            notdetected:

            sll $16, $16, 1
            addi $19, $19, 1
            bne $16, $20, continuecol
            srl $16, $16, 5
            addi $19, $19, -5
            j getbacktorow
            continuecol:
            j forcol

        getbacktorow:
        mult	$22, $23			
        mflo	$24			
        addu $24, $24, $21
        

        sll $12, $12, 1
        addi $18, $18, 1
        bne $12, $15, continuerow
        srl $12, $12, 4
        addi $18, $18, -4
        continuerow:

        beq $6, $0, forrow    \\branch if hasnt been detected

    ori $10, $0, 1
    bne $7, $10, notfirst
    first:
        addu $24, $24, $2     //contains address of our symbol
        lw $26, 0($24)   //the exact 7seg symbol in second digit
        sw $26, 0($11)   // store at the seg address
        j done
    notfirst:
    addi $10, $10, 1
    bne $7, $10, notsecond
    second:
        addu $24, $24, $3     //contains address of our symbol
        lw $26, 0($24)   //the exact 7seg symbol in second digit
        sw $26, 4($11)   // store at the seg address
        j done
    notsecond:
    addi $10, $10, 1
    bne $7, $10, fourth
    third:
        addu $24, $24, $4     //contains address of our symbol
        lw $26, 0($24)   //the exact 7seg symbol in second digit
        sw $26, 8($11)   // store at the seg address
        j done
    fourth:
        addu $24, $24, $5     //contains address of our symbol
        lw $26, 0($24)   //the exact 7seg symbol in second digit
        sw $26, 12($11)   // store at the seg address
    done:

    j for

delay:   //amount of delay = ($27 * 400ns) assuming each intruction executes in 200 ns
    for:
        addi $27, $27, -1
        bne $27, $0, for
    jr $31

.end main 

/*********************************************************************
 * This is the actual interrupt handler that gets installed
 * in the interrupt vector table. It jumps to the core-timer
 * interrupt handler function.
 *
 * Note: The ".section .vector_0" is not allocatable. Hence to force
 * this section to be allocatable, use the "ax" directive.
 ********************************************************************/
.section .vector_0,code
   j      CoreTimerIntHandler

/*********************************************************************
 * CoreTimerIntHandler()
 * Interrupt handler function for core-timer. The function
 * clears the interrupt flag, shows one digit on the seven segment board and updates the
 * core-timer registers.
 *
 * pre-condition: A jump to ISR is registered in vector table
 * Input: none
 * Output: none
 * Side effect: shows one digit on the seven segment board
 ********************************************************************/
.text
.ent CoreTimerIntHandler 
CoreTimerIntHandler:
   /* interrupt prologue */
   addiu sp, sp, -20
   sw $1, 0(sp)
   sw t0, 4(sp)
   sw t1, 8(sp)
   
   mfc0 t1, $14          /* read EPC register (program counter at last exeption) */
   sw t1, 12(sp)      /* save EPC on stack */
   
   mfc0 t1, $12         /* read STATUS register */
   sw t1, 16(sp)         /* save STATUS on stack */
   
   mfc0        t0, $13          /* read CAUSE register */
   srl         t0, t0,0xA      /* align RIPL (Requested Interrupt Priority Level) to bit 0 */
   ins         t1, t0, 10, 6      /* insert RIPL to IPL(Interrupt Priority Level) field (copy and replace from 6 LSBs of k0 to k1 starting at bit 10 of k1, k1<15:10> = k0<5:0>) */
   ins         t1, zero, 1, 4	/* k1<4:1> = zero<3:0> */
   mtc0        t1, $12         /* write STATUS register  (status<15:10> = cause<15:10>, status<4:1> = 0)  */
   
   
   /* set up t0 with time period and then call the update core-timer routine for next interrupt. */
   ori     t0, zero, TIMER_PERIOD
   mtc0	   $0, $9   // count register ($9) in coprocessor0 = 0
   mtc0	   t0, $11  // compare register ($11) in coprocessor0 = TIMER_PERIOD
   
   /* clear interrupt flag */
   addiu   t1, zero, 1
   la      t0, IFS0CLR
   sw      t1, 0(t0)	// IFS0<0> = 0
   
   //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
   
   la t0, LATBCLR
   addi t1, zero, 0x0fff
   sw t1, 0(t0)
   
   la t1, InterruptCounter
   lw t0, 0(t1)
   addiu t0, t0, 4
   sw t0, 0(t1)	      // InterruptCounter = InterruptCounter + 4
   andi t0, t0, 0xf     // t0 = InterrupCounter%16
   la t1, seg
   add t0, t1, t0       // t0 = seg address + InterrupCounter%16
   
    lw t1, 0(t0)        // t1 = pattern
    andi t1, t1, 0x0fff
    la t0, LATBSET
    sw t1, 0(t0)        // LATB<11:0> = seg<11:0>
      
   //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
   
   /* interrupt epilogue */
   di                      /* disable interrupts */
   
   lw t1, 12(sp)      /* restore EPC from stack */
   mtc0 t1, $14
   
   lw t1, 16(sp)         /* restore STATUS from stack */
   mtc0 t1, $12
   
   lw $1, 0(sp)
   lw t0, 4(sp)
   lw t1, 8(sp)
   addiu sp, sp, 20
   
   ei                        /* enable interrupts */
   /* return from interrupt */
   eret        
.end CoreTimerIntHandler
   
 /*********************************************************************
 * InterruptSetup()
 *
 * cause<23> = 1
 * ei
 * count = 0
 * compare = TIMER_PERIOD
 * IFS0CLR<0> = 0
 * IPC0<4:2> = CT_INT_PRIOR_3
 * IEC0<0> = CT_INT_ON
 ********************************************************************/
.ent InterruptSetup
InterruptSetup:
    /* function prologue - save registers used in this function 
     * on stack and adjust stack-pointer
     */
   addiu   sp, sp, -8
   sw      s0, 0(sp)
   sw      s1, 4(sp)

   //INTEnableSystemMultiVectoredInt:
   mfc0    s0, $13
   lui     s1, 0x0080
   or      s0, s0, s1
   mtc0    s0, $13  // bit <23> (IV bit = Interrupt Vector) in the cause register ($13) in coprocessor0 is set
   ei      /* enable system-wide interrupts */
   
   //OpenCoreTimer:
   ori     s0, zero, TIMER_PERIOD  // s0 = TIMER_PERIOD
   mtc0	   $0, $9   // count register ($9) in coprocessor0 = 0
   mtc0	   s0, $11  // compare register ($11) in coprocessor0 = TIMER_PERIOD
   
   //mCTClearIntFlag:
   addiu   s1, zero, 1
   la      s0, IFS0CLR
   sw      s1, 0(s0)	// bit <0> in the Interrupt Flag Status register is cleared
   
   //mCTSetIntPriority:
   addiu   s1, zero, (7 << 2)
   la      s0, IPC0CLR
   sw      s1, 0(s0)
   ori     s0, zero, CT_INT_PRIOR_3 // s0 = CT_INT_PRIOR_3
   sll     s1, s0, 2
   la      s0, IPC0SET
   sw      s1, 0(s0)	// bits <4:2> in the Interrupt Priority Control register (of the core timer interrupt), which are the core timer interrupt priority bits = CT_INT_PRIOR_3
   
   //mCTIntEnable:
   ori     s1, zero, CT_INT_ON	// s1 = CT_INT_ON
   la      s0, IEC0SET
   sw      s1, 0(s0)	// bit <0> in the Interrupt Enable Control register (of the core timer interrupt), which is the core timer interrupt enable bit = CT_INT_ON
   
   /* function epilogue - restore registers used in this function
     * from stack and adjust stack-pointer
     */
   lw      s1, 4(sp)
   lw      s0, 0(sp)
   addiu   sp, sp, 8
   
   /* return to caller */
   jr      ra
.end InterruptSetup