
    lui $t0, 0x1001           # $t0 = 0x10010000


    lw $t1, 0($t0)            # A_low
    lw $t2, 4($t0)            # A_high


    lw $t3, 8($t0)            # B_low
    lw $t4, 12($t0)           # B_high


    multu $t1, $t3
    mflo $t5                  
    mfhi $t6                  


    multu $t2, $t3
    mflo $t7                  
    mfhi $t8                 


    multu $t1, $t4
    mflo $t9                  
    mfhi $s0      
    
    multu $t2, $t4
    mflo $s1              
    mfhi $s2               

    addu $s3, $t6, $t7        
    sltu $a0, $s3, $t6        
    addu $s3, $s3, $t9        
    sltu $a1, $s3, $t9        
    or $a1, $a0, $a1       

    addu $t8, $t8, $a1
    
    addu $s4, $t8, $s0        
    sltu $a2, $s4, $t8        
    addu $s4, $s4, $s1        
    sltu $a3, $s4, $s1       
    or $a3, $a3, $a2     
    
    addu $s2, $s2, $a3    

    sw $s2, 16($t0)        
    sw $s4, 20($t0)        
    sw $s3, 24($t0)     
    sw $t5, 28($t0)   
         
.data 0x10010000



.word 0x01204854    #lsb
.word 0xa5412345    #Msb

.word 0x254f45ba    #lsb
.word 0x01251234    #msb
    
