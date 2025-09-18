; ======================================================
; Project   : Lab01 Basic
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
    
    x1  EQU 0x00
    x2  EQU 0x01
    y1  EQU 0x02
    y2  EQU 0x03
    A1  EQU 0x10
    A2  EQU 0x11
    ANS EQU 0x20

INIT:
    MOVLW 0xB6
    MOVWF x1
    MOVLW 0x0C
    MOVWF x2
    MOVLW 0xD3
    MOVWF y1
    MOVLW 0xB7
    MOVWF y2
    
    MOVF x1, W
    ADDWF x2, W
    MOVWF A1
    
    MOVF y2, W
    SUBWF y1, W
    MOVWF A2
    
    CPFSGT A1       ; if A1 > A2, then skip
    GOTO SMALLER
    GOTO BIGGER
    
SMALLER:
    MOVLW 0x01
    GOTO CONT
BIGGER:
    MOVLW 0xFF
    GOTO CONT
CONT:
    MOVWF ANS
    SLEEP
END