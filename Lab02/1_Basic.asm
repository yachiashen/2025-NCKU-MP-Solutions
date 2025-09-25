; ======================================================
; Project   : Lab02 Basic
; Author    : yachiashen
; Date      : 2025-09-25
; Tool      : MPLAB X IDE v6.25 (macOS)
; Assembler : pic-as v3.10 (XC8 v3.10)
; ======================================================
List p=18f4520
    #include <pic18f4520.inc>
    CONFIG OSC = INTIO67
    CONFIG WDT = OFF
    ORG 0x00
    
    MOVLB 1
    MAX   EQU 0x100
    COUNT EQU 0x101
    
    LFSR 0, 0x120
    LFSR 1, 0x122
INIT:
    MOVLW 0x8E
    MOVWF 0x20, 1
    MOVLW 0x37
    MOVWF 0x21, 1
    
    MOVLW 0x05
    MOVWF MAX           ; MAX = 5
    CLRF COUNT          ; set COUNT to 0
    GOTO LOOP
EVEN:
    MOVF POSTINC0, W
    ADDWF INDF0, W
    MOVWF POSTINC1
    
    INCF COUNT
    GOTO LOOP
ODD:
    BSF STATUS, 0       ; set Carry' = Borrow = 0
    MOVF POSTINC0, W
    SUBFWB INDF0, W     ; WREG - f - Carry'
    MOVWF POSTINC1
    
    INCF COUNT
    GOTO LOOP
LOOP:
    MOVF MAX, W
    CPFSLT COUNT        ; skip if COUNT < MAX
    GOTO FINISH
    
    BTFSC COUNT, 0      ; skip if EVEN
    GOTO ODD
    GOTO EVEN
FINISH:
    SLEEP
END