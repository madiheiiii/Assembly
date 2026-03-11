// factorial of a positive integer 

s0: DC "n! Enter n:\0"
s1: DC "!=\0"

    addi x5, x0, s0
    ecall x0, x5, 4        ; save s0 in x5
    ecall x6, x0, 5        ; read from user and save in x6
    
    addi x7, x0, 1         ; initialize result = 1
    addi x8, x0, 1         ; initialize counter = 1
    
factorial_loop:
    addi x9, x6, 1         ; x9 = n + 1
    bge x8, x9, end_loop   ; if counter >= n+1 goes to end loop
    mul x7, x7, x8         ; result = result * counter
    addi x8, x8, 1         ; counter++
    beq x0, x0, factorial_loop
    
end_loop:
    ecall x0, x7, 0        ; Output result