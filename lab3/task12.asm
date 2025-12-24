
    lui $22, 0x1001         # $22 = 0x10010000
    ori $22, $22, 0x0000    

    ori     $2, $0, 2         
    ori     $5, $0, 1   
    ori	    $10, $10, 3     
    ori     $8, $0, 190

for1:                           
    add     $3, $0, $2        
    div     $8, $2
    mflo    $3              

for2:                         
    div     $8, $3
    mfhi    $4               
    beq     $4, $0, not_prime 

    addi    $3, $3, -1       
    bne     $3, $5, for2     

   
prime:
    sw      $8, 0($22)       
    addiu   $22, $22, 4    

not_prime:
    addi    $8, $8, -1        
    bne     $8, $0, for1    
    j       end

end:
    sw      $10, 0($22)       
    addiu   $22, $22, 4  
