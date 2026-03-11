// sum of integers + formula usage

s0: DC "sum(1..n-1) Enter n:\0"
s1: DC "sum(1.."
s2: DC ")="
s3: DC "(n*(n-1))/2="
newline: DC "\n\0"

    addi x5, x0, s0
    ecall x0, x5, 4        ; output prompt
    ecall x6, x0, 5        ; input n
    
    addi x7, x0, 0         ; sum = 0
    addi x8, x0, 1         ; counter = 1
    
sum_loop:
    bge x8, x6, end_sum    ; if counter >= n, end loop
    add x7, x7, x8         ; sum = sum + counter
    addi x8, x8, 1         ; counter++
    beq x0, x0, sum_loop
    
end_sum:
    ; formula:
    addi x9, x6, -1        ; x9 = n-1
    
    ; calculating n*(n-1)
    addi x10, x0, 0        ; product = 0
    addi x11, x0, 0        ; counter = 0
    
mul:
    bge x11, x9, end_mul   ; if counter >= n-1, done
    add x10, x10, x6       ; product += n
    addi x11, x11, 1       ; counter++
    beq x0, x0, mul
    
end_mul:
    srli x10, x10, 1       ; x10 = product / 2
    
    ; outputs:
    addi x5, x0, s1
    ecall x1, x5, 4        ; output "sum(1.."
    addi x12, x6, -1
    ecall x1, x12, 0       ; output n-1
    addi x5, x0, s2
    ecall x1, x5, 4        ; output ")="
    ecall x1, x7, 0        ; output loop sum
    
    addi x5, x0, newline
    ecall x1, x5, 4        ; output newline
    
    addi x5, x0, s3
    ecall x1, x5, 4        ; output "(n*(n-1))/2="
    ecall x1, x10, 0       ; output formula result
    