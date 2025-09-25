; ======================================================
; Project   : Lab02 Hard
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
    
XCHG MACRO x, y             ; Exchange the values of x and y
    MOVF x, W
    MOVFF y, x
    MOVWF y
ENDM
    
    MOVLB 3
    MAX    EQU 0x300
    COUNT  EQU 0x301
    FLAG   EQU 0x302
    BUFFER EQU 0x303
    
    LFSR 0, 0x320
    LFSR 1, 0x321
INIT:
    MOVLW 0x3E
    MOVWF 0x20, 1
    MOVLW 0x55
    MOVWF 0x21, 1
    MOVLW 0xE3
    MOVWF 0x22, 1
    MOVLW 0x55
    MOVWF 0x23, 1
    MOVLW 0xE3
    MOVWF 0x24, 1
    MOVLW 0x55
    MOVWF 0x25, 1
    MOVLW 0x55
    MOVWF 0x26, 1
    MOVLW 0x3E
    MOVWF 0x27, 1
    
    MOVLW 0x08
    MOVWF MAX               ; MAX = 8
    CLRF COUNT              ; set COUNT to 0
    GOTO INNER_LOOP

; BUBBLE SORT
OUTER_LOOP:
    CLRF COUNT
    LFSR 0, 0x320
    LFSR 1, 0x321
    DECFSZ MAX              ; --MAX, skip if MAX == 0
    GOTO INNER_LOOP
    
    MOVLW 0x08
    MOVWF MAX               ; restore MAX = 8
    LFSR 1, 0x321
    GOTO PALINDROME_CHECK
INNER_LOOP:
    INCF COUNT
    MOVF MAX, W
    CPFSLT COUNT            ; skip if COUNT < MAX
    GOTO OUTER_LOOP
    
    MOVF INDF0, W
    CPFSLT INDF1
    GOTO NEXT_PAIR
    XCHG INDF0, INDF1
    
    NEXT_PAIR:
        MOVF POSTINC0
        MOVF POSTINC1
        GOTO INNER_LOOP

MOVE_PTRs_LEFT:
    MOVF MAX, W
    CPFSLT COUNT            ; skip if COUNT < MAX
    GOTO PALINDROME_CHECK
    
    INCF COUNT
    MOVF POSTDEC0
    MOVF POSTDEC1
    GOTO MOVE_PTRs_LEFT
    
PALINDROME_CHECK:
    MOVLW 0x01
    CPFSLT FLAG             ; skip if FLAG < 1
    GOTO NON_PALINDROME
    
    MOVFF INDF0, BUFFER
    SWAPF BUFFER
    DECF MAX
    CLRF COUNT
    MOVLW 0x01
    MOVWF FLAG              ; assume NOT palindrome
    
    COMPARE_LOOP:
        MOVF MAX, W
        CPFSLT COUNT        ; skip if COUNT < MAX
        GOTO PALINDROME_CHECK

        INCF COUNT
        MOVF POSTINC0
        MOVF POSTINC1

        MOVF INDF0, W
        CPFSEQ BUFFER       ; skip if BUFFER == WREG (match!)
        GOTO COMPARE_LOOP
	
	PAIR_REARRANGE:         ; move pair towards the unprocessed end
	    MOVF MAX, W
	    CPFSLT COUNT        ; skip if COUNT < MAX
	    GOTO PALINDROME_FOUND
	    
	    XCHG INDF0, INDF1
	    INCF COUNT
	    MOVF POSTINC0
	    MOVF POSTINC1
	    GOTO PAIR_REARRANGE
	    
    PALINDROME_FOUND:
        MOVLW 0x00
        MOVWF FLAG          ; clear FLAG
        CLRF COUNT
        DECFSZ MAX          ; --MAX, skip if MAX == 0
        GOTO MOVE_PTRs_LEFT
        GOTO FINISH
	    
NON_PALINDROME:
    MOVLW 0x08
    MOVWF MAX               ; restore MAX = 8
    CLRF COUNT
    LFSR 0, 0x320
    WRITE_FF_LOOP:
        MOVLW 0xFF
        MOVWF POSTINC0
        INCF COUNT
        MOVF MAX, W
        CPFSLT COUNT        ; skip if COUNT < MAX
        GOTO FINISH
        GOTO WRITE_FF_LOOP
FINISH:
    SLEEP
END