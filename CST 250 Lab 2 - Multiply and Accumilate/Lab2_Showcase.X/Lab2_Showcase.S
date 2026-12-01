// Name: James Holland
// Programming Assignment: MAC Function (Multiply & Accumilate)
#include <xc.h>
    
.global main
.set noreorder
.data
    x: .space 4*20
    y: .space 4*20
    n: .word 4
    MAC_ACC: .space 4 // product total, end location
    
.ent main
main:
    la t9, n_INPUT
    lw t0, 0(t9)
    la t9, n
    sw t0, 0(t9) // n = n_INPUT
    
    la t1, X_INPUT // t1 = &X_INPUT
    la t2, x	   // t2 = &x
    la t3, Y_INPUT // t3 = &Y_INPUT
    la t4, y       // t4 = &y
    
store:
    lw t5, 0(t1) // t5 = *t1
    sw t5, 0(t2) // x[i] = X_INPUT[i]
    
    lw t5, 0(t3) // t5 = *t3
    sw t5, 0(t4) // y[i] = Y_INPUT[i]
    
    addiu t1, t1, 4 // moving X_INPUT to next element
    addiu t2, t2, 4 // moving x to next element
    addiu t3, t3, 4 // moving Y_INPUT to next element
    addiu t4, t4, 4 // moving y to next element
    
    addiu t0, t0, -1 // n -= 1
    bnez t0, store
    nop
    
// resetting temporary vars to 0 for re-use later
li t9, 0
li t1, 0
li t3, 0
lw t7, n_INPUT

outside_loop: // element change function
    addiu t2, t2, -4 // x[i] -> x[i + 1]
    addiu t4, t4, -4 // y[i] -> y[i + 1]
    lw t1, 0(t2) // t1 = x[i]
    lw t3, 0(t4) // t3 = y[i]
    
    li t5, 0 // resetting temp variable
    
if_zero:
    // if x[i] or y[i] == 0, move onto next word
    beqz t1, then_zero
    nop
    beqz t3, then_zero
    nop
    
inside_loop: // multiply function
    addu t5, t5, t3 // product += y[i]
    j cont_prog
    nop
    
then_zero:
    li t5, 0 // loading zero into $t5 if x or y == 0
    
cont_prog:
    addiu t1, t1, -1 // decrement x
    bgtz t1, inside_loop // if (x > 0) jump to inside_loop
    nop
    addu t9, t9, t5 // add accumilator $t5 to MAC_ACC reg
    
    addiu t7, t7, -1 // decrement n_INPUT
    bgtz t7, outside_loop // if (n_INPUT > 0) jump to outside_loop
    nop
    
    sw t9, MAC_ACC // storing final value into MAC_ACC
    
endless_loop:
    j endless_loop
    nop
    
.end main
X_INPUT: .word 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20
Y_INPUT: .word 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20
n_INPUT: .word 20