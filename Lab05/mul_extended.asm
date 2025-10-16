#include "xc.inc"
GLOBAL _mul_extended
PSECT mytext, local, class=CODE, reloc=2

_mul_extended:    
    MOVLW 0x00
    MOVWF 0x01
    
    MOVLW 0x80
    MOVWF 0x02
    
    MOVLW 0x00
    MOVWF 0x03
    
    MOVLW 0xC0
    MOVWF 0x04
    
    RETURN