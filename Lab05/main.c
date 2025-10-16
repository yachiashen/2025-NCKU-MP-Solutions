/*
 * ======================================================
 * Project   : Lab05 (Basic/Advanced/Hard)
 * Author    : yachiashen
 * Date      : 2025-10-16
 * Tool      : MPLAB X IDE v6.25 (macOS)
 * Compiler  : XC8 v3.10
 * ======================================================
 */
#include <xc.h>
#define _XTAL_FREQ 20000000
#pragma config WDT = OFF

//extern unsigned char add(unsigned char n);
//void main(void){
//    volatile unsigned char ans = add(2);
//    while(1);
//    return;
//}

extern unsigned char is_prime(unsigned char n);                     // Basic
extern unsigned int  count_primes(unsigned int n, unsigned int m);  // Advanced
extern          long mul_extended(int n, int m);                    // Hard

//void main(void){
////    volatile int i=0, count=0;
//    volatile unsigned char ans = is_prime(2);
//    
//    // check answer is right(by counting, total count should be '54')
////    for(i=0 ; i<256 ; i++){
////        volatile unsigned char ans = is_prime(i);
////        if(ans==1) count++;
////        __delay_us(10);
////    }
//    // have to add the Break Point on next line!
//    while(1);
//    return;
//}

//void main(void){
//    volatile unsigned int ans = count_primes(35677, 65521);
//    while(1);
//    return;
//}

void main(void){
    volatile long ans = mul_extended(-32768, 60000);
    while(1);
    return;
}