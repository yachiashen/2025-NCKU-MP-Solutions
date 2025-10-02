; ======================================================
; Project   : Lab03 Advanced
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
    
    MINUEND_H    EQU 0x00
    MINUEND_L    EQU 0x01
    SUBTRAHEND_H EQU 0x10
    SUBTRAHEND_L EQU 0x11
    ANS_H        EQU 0x20
    ANS_L        EQU 0x21

    CLRF ANS_H
    CLRF ANS_L
INIT:
    MOVLW 0x74
    MOVWF MINUEND_H
    MOVLW 0x58
    MOVWF MINUEND_L
    MOVLW 0x40
    MOVWF SUBTRAHEND_H
    MOVLW 0x46
    MOVWF SUBTRAHEND_L
    
    COMF SUBTRAHEND_H       ; one's complement
    NEGF SUBTRAHEND_L       ; two's complement
    BTFSC STATUS, 0         ; check carry
    INCF SUBTRAHEND_H
    
    MOVF MINUEND_L, W
    ADDWF SUBTRAHEND_L, W
    MOVWF ANS_L
    
    MOVF MINUEND_H, W
    ADDWFC SUBTRAHEND_H, W
    MOVWF ANS_H
FINISH:
    SLEEP
END