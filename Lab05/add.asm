#include "xc.inc"
GLOBAL _add
PSECT mytext, local, class=CODE, reloc=2
 
 
test MACRO x1
    local loop
    MOVLW 0x02
    MOVWF x1
    loop:
        DECF WREG
        CPFSGT 0x30
        GOTO loop
ENDM
_add:
    MOVFF 0x001, LATD
    MOVFF 0x003, LATC
    
    MOVFF LATD, WREG
    ADDWF 0x003, W
    MOVFF WREG, 0x001
    
    test 0x30
    RCALL loop
    MOVLW 0x3C
    ADDWF 0x35
    
    INCF 0x35
    NOP
    RETURN
    
loop:
    MOVLW 0x64
    MOVWF 0x35
    RETURN
    