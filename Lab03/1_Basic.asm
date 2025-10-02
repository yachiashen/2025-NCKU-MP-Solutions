; ======================================================
; Project   : Lab03 Basic
; Author    : yachiashen
; Date      : 2025-10-02
; Tool      : MPLAB X IDE v6.25 (macOS)
; Assembler : pic-as v3.10 (XC8 v3.10)
; ======================================================
List p=18f4520
    #include <pic18f4520.inc>
    CONFIG OSC = INTIO67
    CONFIG WDT = OFF
    ORG 0x00
    
    BUFFER EQU 0x00
    
    CLRF BUFFER
    CLRF TRISA
INIT:
    MOVLW 0xA6
    MOVWF BUFFER
    
    RRCF BUFFER
    RLCF TRISA
    
    RRCF BUFFER
    RLCF TRISA
    
    RRCF BUFFER
    RLCF TRISA
    
    RRCF BUFFER
    RLCF TRISA
    
    RRCF BUFFER
    RLCF TRISA
    
    RRCF BUFFER
    RLCF TRISA
    
    RRCF BUFFER
    RLCF TRISA
    
    RRCF BUFFER
    RLCF TRISA
FINISH:
    SLEEP
END