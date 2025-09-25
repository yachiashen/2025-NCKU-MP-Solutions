; ======================================================
; Project   : Lab02 Advanced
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
    
    MOVLB 2
    MAX_A   EQU 0x20B
    MAX_B   EQU 0x20C
    COUNT_A EQU 0x21B
    COUNT_B EQU 0x21C
    
    LFSR 0, 0x200       ; pointer_A
    LFSR 1, 0x210       ; pointer_B
    LFSR 2, 0x220       ; pointer_ANS
INIT:
    ; Sequence A[i]
    MOVLW 0x00
    MOVWF 0x00, 1
    MOVLW 0x33
    MOVWF 0x01, 1
    MOVLW 0x58
    MOVWF 0x02, 1
    MOVLW 0x7A
    MOVWF 0x03, 1
    MOVLW 0xC4
    MOVWF 0x04, 1
    MOVLW 0xF0
    MOVWF 0x05, 1
    
    ; Sequence B[j]
    MOVLW 0x09
    MOVWF 0x10, 1
    MOVLW 0x58
    MOVWF 0x11, 1
    MOVLW 0x6E
    MOVWF 0x12, 1
    MOVLW 0xB8
    MOVWF 0x13, 1
    MOVLW 0xDD
    MOVWF 0x14, 1
    
    MOVLW 0x06
    MOVWF MAX_A         ; MAX_A = 6
    CLRF COUNT_A        ; set COUNT to 0
    MOVLW 0x05
    MOVWF MAX_B         ; MAX_B = 5
    CLRF COUNT_B        ; set COUNT_B to 0
    
    GOTO LOOP
INSERT_A:
    MOVFF POSTINC0, POSTINC2
    INCF COUNT_A
    GOTO CHECK_DONE
INSERT_B:
    MOVFF POSTINC1, POSTINC2
    INCF COUNT_B
    GOTO CHECK_DONE
CHECK_DONE:
    MOVF MAX_A, W
    CPFSLT COUNT_A      ; skip if COUNT_A < MAX_A
    GOTO REMAINING_B    ; All A[i] done, switch to process the remaining B[j]
    MOVF MAX_B, W
    CPFSLT COUNT_B      ; skip if COUNT_B < MAX_B
    GOTO REMAINING_A    ; All B[j] done, switch to process the remaining A[i]
    GOTO LOOP
LOOP:
    MOVF INDF0, W
    CPFSLT INDF1        ; skip if B[j] < A[i]
    GOTO INSERT_A       ; A[i] <= B[j], for Stable Merge!
    GOTO INSERT_B       ; A[i] > B[j]
    
REMAINING_A:
    MOVF MAX_A, W
    CPFSLT COUNT_A      ; skip if COUNT_A < MAX_A
    GOTO FINISH
    
    MOVFF POSTINC0, POSTINC2
    INCF COUNT_A
    GOTO REMAINING_A
REMAINING_B:
    MOVF MAX_B, W
    CPFSLT COUNT_B      ; skip if COUNT_B < MAX_B
    GOTO FINISH
    
    MOVFF POSTINC1, POSTINC2
    INCF COUNT_B
    GOTO REMAINING_B
FINISH:
    SLEEP
END