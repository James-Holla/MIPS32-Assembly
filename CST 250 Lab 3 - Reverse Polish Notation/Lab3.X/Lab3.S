// Name: James Holland
// Programming Assignment: Lab 3 - Reverse Polish Notation (RPN)
#include <xc.h>
    
.global main
.set noreorder
    
.data
    // MACRO DEFINITIONS
    decimal: .space 11
    count: .space 2
    // PUSH MACRO
    .macro push reg
    addiu sp, sp, -4
    sw \reg, 0(sp)
    .endm
    
    // POP MACRO
    .macro pop reg
    lw \reg, 0(sp)
    addiu sp, sp, 4
    .endm
    
    // LAB 3 DECLARATIONS
    EXPR: .word 3 // revert back to 3
	  .word 4
	  .word 0x80000000 + '*' // negative number
	  .word 5
	  .word 6
	  .word 0x80000000 + '-'
	  .word 0x80000000 + '+'
	  .word 0x80000000 + '='
	  // 3 4 * 5 6 -+= -> (3 * 4) + (5 - 6) = 
	  
    RESULT: .word 0
    ERROR: .space 4
.text
.ent main
main:
    // normal initialization
    li s7, 0
    la s0, EXPR // initialize pointer with array address
    equation_scan:
	lw s1, 0(s0) // get array element data
	// multiply subroutine
	la s2, MULT_OP
	lw s2, 0(s2)
	beq s2, s1, mult_jmp
	nop
	
	// add function
	la s3, ADD_OP
	lw s3, 0(s3)
	beq s3, s1, add_jmp
	nop
	
	// subtract function
	la s4, SUB_OP
	lw s4, 0(s4)
	beq s4, s1, sub_jmp
	nop
	
	// result function
	la s5, EQU_OP
	lw s5, 0(s5)
	beq s5, s1, result_jmp
	nop
	
	bltz s1, error
	nop
	
	// if pointing to a number, push that number
	push s1
	j next_op
	nop
	
	mult_jmp:
	    move a0, t2 // calling multiply subroutine
	    move a1, t3
	    jal multiply
	    nop
	    j next_op
	    nop
	    
	add_jmp:
	     pop s1
	     move s2, s1
	     pop s1
	     add s1, s1, s2
	     push s1
	     j next_op
	     nop
	     
	sub_jmp:
	    pop s1
	    move s2, s1
	    pop s1
	    subu s1, s2, s1
	    push s1
	    j next_op
	    nop
	    
	next_op:
	addiu s0, s0, 4 
	j equation_scan // started from the bottom now we here
	nop
	
	result_jmp:
	    pop s1
	    la s0, RESULT
	    sw s1, 0(s0)
	    move s0, s1
	    j lab3_done
	    nop 
	    
	error:
	    la s0, ERROR
	    li s1, 1
	    sw s1, 0(s0)
	
lab3_done:
    j lab3_done
    nop
    
.end main
    
.ent multiply
multiply:
    pop s1
    move a0, s1
    pop s1
    move a1, s1
    li s7, 0
    
    loop:
    add s7, s7, a1
    subu a0, a0, 1
    bnez a0, loop
    nop
    move s1, s7
    push s1 // storing mult
    
    move v0, t7
    jr ra
    nop
    
.end multiply
    
MULT_OP: .word 0x80000000 + '*'
ADD_OP: .word 0x80000000 + '+'
SUB_OP: .word 0x80000000 + '-'
EQU_OP: .word 0x80000000 + '='