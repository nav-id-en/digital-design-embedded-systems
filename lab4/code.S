#include <xc.h>
#include <configbits.c>
    .global main
    
  .ent main
  main:
    addiu $9, $0, 0x8000
    sw $9, 0($8)

    
    
   .end main