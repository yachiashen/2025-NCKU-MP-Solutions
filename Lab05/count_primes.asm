; ======================================================
; Project   : Lab05 Advanced
; Author    : yachiashen
; Date      : 2025-10-16
; Tool      : MPLAB X IDE v6.25 (macOS)
; Assembler : pic-as v3.10 (XC8 v3.10)
; ======================================================
#include "xc.inc"
GLOBAL _count_primes
PSECT mytext, local, class=CODE, reloc=2

INCF_2 MACRO xh, xl
    INCF xl
    BTFSC STATUS, 0
    INCF xh                 ; carry = 1
ENDM

CPFSGT_2 MACRO xh, xl, yh, yl, flag
    LOCAL check, bigger, non_bigger, finish
    MOVF yh, W
    CPFSGT xh
    GOTO check              ; xh <= yh
    GOTO bigger             ; xh > yh
    check:
        MOVF xh, W
        CPFSEQ yh
        GOTO non_bigger     ; xh < yh
        
        ; xh == yh
        MOVF yl, W
        CPFSGT xl
        GOTO non_bigger     ; xl <= yl
        GOTO bigger         ; xl > yl
    bigger:
        MOVLW 0x01
        MOVWF flag
        GOTO finish
    non_bigger:
        MOVLW 0xFF
        MOVWF flag
        GOTO finish
    finish:
ENDM

ANS_H       EQU 0x40
ANS_L       EQU 0x41

DIVIDEND_H  EQU 0x20
DIVIDEND_L  EQU 0x21
DIVISOR_H   EQU 0x22
DIVISOR_L   EQU 0x23
QUOT_H      EQU 0x24
QUOT_L      EQU 0x25
REM_H       EQU 0x26
REM_L       EQU 0x27
FIRST       EQU 0x28
COUNT       EQU 0x29
FLAG        EQU 0x2A

BUFFER_H    EQU 0x30
BUFFER_L    EQU 0x31

_count_primes:
    BCF WDTCON, 0
    
    MOVLW 0x01
    CPFSEQ FIRST
    RCALL FIRST_INPUT
    
    TSTFSZ 0x02
    GOTO INIT
    MOVLW 0x01
    CPFSGT 0x01
    INCF DIVIDEND_L       ; input <= 1
    
    
    
    GOTO INIT
NEXT:
    INCF_2 DIVIDEND_H, DIVIDEND_L
    MOVFF DIVIDEND_H, BUFFER_H
    MOVFF DIVIDEND_L, BUFFER_L
INIT:
    CLRF DIVISOR_H
    MOVLW 0x01
    MOVWF DIVISOR_L        ; DIVISOR_L start from 1
    
    RCALL LOOP
    
CONTINUE:
;    INCF_2 0x02, 0x01
    MOVF BUFFER_L, W
    CPFSEQ 0x03
    GOTO NEXT
    MOVF BUFFER_H, W
    CPFSEQ 0x04
    GOTO NEXT

FINISH:
    MOVFF ANS_L, 0x01
    MOVFF ANS_H, 0x02
    RETURN
    
; ========= subroutine =========    
LOOP:
    BTFSS BUFFER_L, 0
    GOTO NON_PRIME          ; Multiples of 2
    
    INCF_2 DIVISOR_H, DIVISOR_L
    TSTFSZ DIVISOR_H
    GOTO IS_PRIME           ; DIVISOR_H != 0
    GOTO CHECK1             ; DIVISOR_H == 0
CHECK1:
    MOVF DIVISOR_L, W
    MULWF DIVISOR_L
    
    CPFSGT_2 PRODH, PRODL, BUFFER_H, BUFFER_L, FLAG

    MOVLW 0x01
    CPFSEQ FLAG
    GOTO CHECK2
    GOTO IS_PRIME           ; DIVISOR^2 > BUFFER
CHECK2:
    RCALL DIVIDE
    TSTFSZ REM_H
    GOTO LOOP
    TSTFSZ REM_L
    GOTO LOOP
    GOTO NON_PRIME

IS_PRIME:
    INCF_2 ANS_H, ANS_L
    RETURN
NON_PRIME:
    RETURN
; ========= subroutine =========
DIVIDE:
udiv16_start:
    CLRF    QUOT_L
    CLRF    QUOT_H
    CLRF    REM_L
    CLRF    REM_H

    MOVLW   16
    MOVWF   COUNT
udiv16_loop:
    RLCF    DIVIDEND_L
    RLCF    DIVIDEND_H
    RLCF    REM_L
    RLCF    REM_H

    BCF     STATUS, 0
    RLCF    QUOT_L
    RLCF    QUOT_H

    MOVF    DIVISOR_L, W
    SUBWF   REM_L
    MOVF    DIVISOR_H, W
    SUBWFB  REM_H

    BTFSC   STATUS, 0
    GOTO    udiv16_setbit

    MOVF    DIVISOR_L, W
    ADDWF   REM_L
    MOVF    DIVISOR_H, W
    ADDWFC  REM_H
    GOTO    udiv16_next

udiv16_setbit:
    BSF     QUOT_L, 0

udiv16_next:
    DECFSZ  COUNT
    GOTO    udiv16_loop
    
    MOVFF BUFFER_L, DIVIDEND_L
    MOVFF BUFFER_H, DIVIDEND_H
    RETURN
; ========= subroutine =========
FIRST_INPUT:
    MOVFF   0x01, DIVIDEND_L
    MOVFF   0x02, DIVIDEND_H
    MOVFF   0x01, BUFFER_L
    MOVFF   0x02, BUFFER_H
    
    INCF FIRST
    RETURN
; ========= subroutine =========