
// Finds and outputs all divisors of a positive integer

s0: DC "Find all divisors.\0"
s1: DC "Enter i:\0"
s2: DC "Divisors:\0"
newline: DC "\n\0"

    ; output header and get input
    addi x5, x0, s0
    ecall x0, x5, 4
    addi x5, x0, s1
    ecall x1, x5, 4
    ecall x6, x0, 5
    
    ; output divisors header
    addi x5, x0, s2
    ecall x1, x5, 4
    addi x5, x0, newline
    ecall x1, x5, 4
    
    ; find and output divisors
    addi x7, x0, 1
    
loop:
    rem x8, x6, x7
    bne x8, x0, skip
    
    ecall x0, x7, 0        ; output divisor
 
    
skip:
    addi x7, x7, 1
    addi x9, x6, 1
    blt x7, x9, loop       ; continue if divisor < i+1