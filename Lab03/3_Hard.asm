; ======================================================
; Project   : Lab03 Hard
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
    INCF 0x01
FINISH:
    SLEEP
END