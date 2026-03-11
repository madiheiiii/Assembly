// dot product of two vectors 

vector1: DF 1.21
         DF 5.85  
         DF -7.3
         DF 23.1
         DF -5.55
    
vector2: DF 3.14
         DF -2.1
         DF 44.2
         DF 11.0
         DF -7.77

    addi x5, x0, 0         ; index = 0
    addi x6, x0, 5         ; size = 5
    fcvt.d.l f3, x0        ; result = 0.0
    
loop:
    bge x5, x6, end        ; if index >= size, end
    
    slli x7, x5, 3         ; byte offset = index * 8 (each double is 8 bytes)
    fld f1, vector1(x7)    ; load vector1[i]
    fld f2, vector2(x7)    ; load vector2[i]
    
    fmul.d f4, f1, f2      ; product = vector1[i] * vector2[i]
    fadd.d f3, f3, f4      ; result += product
    
    addi x5, x5, 1         ; index++
    beq x0, x0, loop
    
end:
    ecall x0, f3, 1        ; output result