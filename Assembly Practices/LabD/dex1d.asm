//Name: Madiheh Mirtorabi, ID: 221276373

//checks for primes

s1: DC "Enter i:\0"
s2: DC "prime\0"
s3: DC "not prime\0"

    addi x5, x0, s1
    ecall x1, x5, 4        ; output s1
    ecall x6, x0, 5        ; read i from user
    
    addi x7, x0, 2         ; start divisor from 2
    addi x8, x0, 1         ; flag for prime (1 = prime, 0 = not prime)
    
loop:
    beq x7, x6, end_loop   ; if divisor == i, end loop
    rem x9, x6, x7         ; i % divisor
    beq x9, x0, not_prime  ; if remainder == 0, not prime
    addi x7, x7, 1         ; increment divisor
    beq x0, x0, loop       ; continue loop
    
not_prime:
    addi x8, x0, 0         ; set flag to 0 (not prime)
    
end_loop:
    beq x8, x0, output_not_prime
    
output_prime:
    addi x5, x0, s2
    ecall x0, x5, 4        ; output "prime"
    beq x0, x0, end
    
output_not_prime:
    addi x5, x0, s3
    ecall x0, x5, 4        ; output "not prime"