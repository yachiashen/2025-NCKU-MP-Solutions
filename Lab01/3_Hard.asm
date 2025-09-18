; ======================================================
; Project   : Lab01 Hard
; Author    : yachiashen
; Date      : 2025-09-18
; Tool      : MPLAB X IDE v6.25 (macOS)
; Assembler : pic-as v3.10 (XC8 v3.10)
; ======================================================
List p=18f4520
    #include <pic18f4520.inc>
    CONFIG OSC = INTIO67
    CONFIG WDT = OFF
    ORG 0x00
    
    FLAG   EQU 0x01
    BUFFER EQU 0x02
    ANS    EQU 0x10
    
INIT:
    MOVLW 0xFF
    MOVWF 0x00
    MOVFF 0x00, BUFFER
    CLRF FLAG           ; set 0 to FLAG
    CLRF ANS            ; set 0 to ANS
    
FOUR:
    MOVLW 0b00010000
    CPFSLT BUFFER       ; if BUFFER < 0b00010000, then skip
    GOTO TWO
    
    MOVLW 0x04
    ADDWF ANS
    
    RLCF BUFFER
    RLCF BUFFER
    RLCF BUFFER
    RLCF BUFFER
    
    MOVLW 0b01000000
    CPFSLT BUFFER       ; if BUFFER < 0b01000000, then skip
    GOTO ONE

TWO:
    MOVLW 0b01000000
    CPFSLT BUFFER       ; if BUFFER < 0b01000000, then skip
    GOTO ONE
    
    MOVLW 0x02
    ADDWF ANS
    
    RLCF BUFFER
    RLCF BUFFER
    
ONE:
    MOVLW 0b10000000
    CPFSLT BUFFER       ; if BUFFER < 0b10000000, then skip
    GOTO CHECK
    
    MOVLW 0x01
    ADDWF ANS
    
CHECK:
    TSTFSZ BUFFER
    GOTO CONT
    INCF ANS
    
CONT:
    SLEEP
END