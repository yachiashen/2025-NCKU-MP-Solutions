; ======================================================
; Project   : Lab01 Advanced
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
    
    MAX	   EQU 0x01
    BUFFER EQU 0x02
    ANS    EQU 0x10

INIT:
    MOVLW 0xFF
    MOVWF 0x00
    MOVFF 0x00, BUFFER
    CLRF ANS            ; set 0 to ANS
    
    MOVLW 0x08
    MOVWF MAX
    
LOOP:
    MOVF ANS, W
    CPFSGT MAX          ; skip if MAX > ANS
    GOTO CONT           ; MAX <= ANS
    
    MOVF BUFFER, W
    BTFSC WREG, 7
    GOTO CONT
    
    INCF ANS
    RLNCF WREG
    MOVWF BUFFER
    GOTO LOOP
    
CONT:
    SLEEP
END