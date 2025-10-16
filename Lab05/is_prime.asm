#include "xc.inc"
GLOBAL _is_prime
PSECT mytext, local, class=CODE, reloc=2

BUFFER  EQU 0x20
DIVISOR EQU 0x21
QUOT    EQU 0x22
REM     EQU 0x23
MAX     EQU 0x24

_is_prime:
    MOVWF BUFFER        ; input has been already in WREG
    MOVLW 0x01
    CPFSGT BUFFER
    GOTO NON_PRIME      ; input <= 1
    GOTO INIT
    
INIT:
    CLRF DIVISOR
    CLRF QUOT
    CLRF REM
    
    MOVLW 0x0F
    MOVWF MAX           ; set MAX = 15
    INCF DIVISOR        ; DIVISOR start from 1
LOOP:
    INCF DIVISOR
    MOVF DIVISOR, W
    CPFSLT MAX
    GOTO CHECK1
    GOTO IS_PRIME       ; MAX < DIVISOR
CHECK1:
    MOVF DIVISOR, W
    MULWF DIVISOR
    MOVF BUFFER, W
    CPFSGT PRODL
    GOTO CHECK2
    GOTO IS_PRIME       ; DIVISOR^2 > BUFFER
CHECK2:
    RCALL DIVIDE
    TSTFSZ REM
    GOTO LOOP
    GOTO NON_PRIME
    
IS_PRIME:
    MOVLW 0x01
    GOTO FINISH
NON_PRIME:
    MOVLW 0xFF
    GOTO FINISH
FINISH:
    RETURN


; ========= subroutine =========
DIVIDE:
    CLRF QUOT
    MOVF BUFFER, W
    MOVWF REM
DIV_LOOP:
    MOVF DIVISOR, W
    SUBWF REM, W        ; WREG = REM - DIVISOR
    BNC DIV_DONE

    MOVF DIVISOR, W
    SUBWF REM

    INCF QUOT
    GOTO DIV_LOOP
DIV_DONE:
    RETURN
; ========= subroutine =========
