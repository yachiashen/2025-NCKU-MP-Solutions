/*
 * ======================================================
 * Project   : Lab08 Basic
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

void main(void){
    
    // Timer2 -> On, prescaler -> 4
    T2CONbits.TMR2ON = 0b1;
    T2CONbits.T2CKPS = 0b01;

    // Internal Oscillator Frequency, Fosc = 125 kHz, Tosc = 8 microseconds
    OSCCONbits.IRCF = 0b001;

    // PWM mode, P1A, P1C active-high; P1B, P1D active-high
    CCP1CONbits.CCP1M = 0b1100;

    // CCP1/RC2 -> Output
    TRISC = 0;
    LATC = 0;

    // Set up PR2, CCP to decide PWM period and Duty Cycle
    /**
     * PWM period
     * = (PR2 + 1) * 4 * Tosc * (TMR2 prescaler)
     * = (0x9b + 1) * 4 * 8?s * 4
     * = 0.019968s ~= 20ms
     */
    PR2 = 0x9b;

    /**
     * Duty cycle
     * = (CCPR1L:CCP1CON<5:4>) * Tosc * (TMR2 prescaler)
     * = (0x0b*4 + 0b01) * 8us * 4
     * = 0.00144s ~= 1450us
     */
    
    //RB0 = input
    TRISB = 0x01;

    // 500  -> CCPR1L = 0x04
    // 1450 -> CCPR1L = 0x0C
    // 2400 -> CCPR1L = 0x14
    CCPR1L = 0x0C;
    CCP1CONbits.DC1B = 0b00;
    
    int flag = 0;
    while (1){
        if (PORTBbits.RB0 == 0){
            //-90
            if (CCPR1L == 0x04){
                CCPR1L = 0x0C;
                flag = 0;
            }
            // 0
            else if (CCPR1L == 0x0C){
                // counterclakwise
                if(flag == 0)
                    CCPR1L = 0x14;
                // clockwise
                else
                    CCPR1L = 0x04;
            }
            //+90
            else if (CCPR1L == 0x14){
                CCPR1L = 0x0C;
                flag = 1;
            }
            __delay_ms(250);     /* wait 0.25s */
        }
    }
}