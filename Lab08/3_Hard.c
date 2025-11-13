/*
 * ======================================================
 * Project   : Lab08 Hard
 * Author    : yachiashen
 * Date      : 2025-11-13
 * Tool      : MPLAB X IDE v6.25 (macOS)
 * Compiler  : XC8 v3.10
 * ======================================================
 */
// PIC18F4520 Configuration Bit Settings
// 'C' source line config statements

#pragma config OSC = INTIO67    // Oscillator Selection bits (Internal oscillator block, port function on RA6 and RA7)
#pragma config PWRT = OFF       // Power-up Timer Enable bit (PWRT disabled)
#pragma config BOREN = ON       // Brown-out Reset Enable bits (Brown-out Reset enabled and controlled by software (SBOREN is enabled))
#pragma config WDT = OFF        // Watchdog Timer Enable bit (WDT disabled (control is placed on the SWDTEN bit))
#pragma config PBADEN = OFF     // PORTB A/D Enable bit (PORTB<4:0> pins are configured as digital I/O on Reset)
#pragma config LVP = OFF        // Single-Supply ICSP Enable bit (Single-Supply ICSP disabled)
#pragma config CPD = OFF        // Data EEPROM Code Protection bit (Data EEPROM not code-protected)

// #pragma config statements should precede project file includes.
// Use project enums instead of #define for ON and OFF.

#include <xc.h>
#include <pic18f4520.h>
#define _XTAL_FREQ 125000

int clockwise = 0;

void __interrupt(high_priority) high_isr(void) {
    if (INTCONbits.TMR0IF) {
        INTCONbits.TMR0IF = 0;
        TMR0 = 230;

        if(clockwise == 0){         // -90 -> +90
            CCP1CONbits.DC1B++;
            if(CCP1CONbits.DC1B>=0b11){
                CCP1CONbits.DC1B=0b00;
                CCPR1L++;
                if(CCPR1L>=0x14){
                    clockwise = 1;
                }
            }
        }
        else if(clockwise == 1){    // +90 -> -90
            CCP1CONbits.DC1B--;
            if(CCP1CONbits.DC1B<=0b00){
                CCP1CONbits.DC1B=0b11;
                CCPR1L--;
                if(CCPR1L<=0x03){
                    clockwise = 0;
                }
            }
        }
    }
}

void main(void) {
    RCONbits.IPEN = 1;
    INTCONbits.GIE = 1;
    
    INTCONbits.TMR0IF = 0;
    INTCONbits.TMR0IE = 0;
    INTCON2bits.TMR0IP = 1;
    
    T0CONbits.TMR0ON = 1;
    T0CONbits.T08BIT = 1;
    T0CONbits.T0CS   = 0;
    T0CONbits.PSA    = 0;
    T0CONbits.T0PS = 0b101;
    TMR0 = 230;
    
    // Timer2 -> On, prescaler -> 4
    T2CONbits.TMR2ON = 1;
    T2CONbits.T2CKPS = 0b01;

    // Internal Oscillator Frequency, Fosc = 125 kHz, Tosc = 8 microseconds
    OSCCONbits.IRCF = 0b001;

    // PWM mode, P1A, P1C active-high; P1B, P1D active-high
    CCP1CONbits.CCP1M = 0b1100;

    // CCP1/RC2 -> Output
    TRISC = 0;
    LATC = 0;

    //RB0 = input
    TRISB = 0x01;

    PR2 = 0x9B;
    // 500  -> CCPR1L = 0x04
    // 1450 -> CCPR1L = 0x0C
    // 2400 -> CCPR1L = 0x14
    CCPR1L = 0x04;
    CCP1CONbits.DC1B = 0b00;
    
    while (1){
        if (PORTBbits.RB0 == 0){
            __delay_ms(200);
            INTCONbits.TMR0IE = !INTCONbits.TMR0IE;
        }
    }
    return;
}