//Name: Madiheh Mirtorabi, ID: 221276373

// square root using bisection method 

s1: DC "Enter a:\0"
s2: DC "Enter precision:\0"
s3: DC "Square root:\0"

a: DF 0.0
precision: DF 0.0
result: DF 0.0
    
    addi x5, x0, s1
    ecall x1, x5, 4        ; output s1
    ecall f1, x0, 6        ; input a (double)
    fsd f1, a(x0)          ; store a
    
    addi x5, x0, s2
    ecall x1, x5, 4        ; read for precision
    ecall f2, x0, 6        ; input precision (double)
    fsd f2, precision(x0)  ; store precision
    
    ; initialize bounds
    fld f3, a(x0)          ; f3 = a

    ; check if a < 1.0
    addi x6, x0, 1
    fcvt.d.l f4, x6        ; f4 = 1.0
    fle.d x7, f3, f4       ; Check if a <= 1.0 (0 if false, 1 if true)
    bne x7, x0, less_than_1
    
    ; for a >= 1: low = 1.0, high = a
    fadd.d f5, f4, f0      ; f5 = 1.0
    fadd.d f6, f3, f0      ; f6 = a
    beq x0, x0, bisection_loop
    
less_than_1:
    ; For a < 1: low = a, high = 1.0
    fadd.d f5, f3, f0      ; f5 = low = a
    fadd.d f6, f4, f0      ; f6 = high = 1.0
    
bisection_loop:
    ; calculate mid = (low + high) / 2.0
    fadd.d f7, f5, f6      ; f7 = low + high
    addi x8, x0, 2
    fcvt.d.l f8, x8        ; f8 = 2.0
    fdiv.d f7, f7, f8      ; f7 = mid = (low + high) / 2.0
    
    ; calculate f(mid) = mid * mid - a
    fmul.d f9, f7, f7      ; f9 = mid * mid
    fsub.d f9, f9, f3      ; f9 = f9 - a
    
    ; check if |f(mid)| < precision
    fsgnjx.d f10, f9, f9   ; f10 = |f(mid)|
    fld f11, precision(x0) ; f11 = precision
    flt.d x9, f10, f11     ; Check if |f(mid)| < precision
    bne x9, x0, root	; (x9 = 0: false, x9 = 1: true)
    
    ; update bounds
    fcvt.d.l f12, x0       ; f12 = 0.0
    flt.d x10, f9, f12     ; Check if f(mid) < 0
    
    beq x10, x0, positive
    
    ; if mid < 0: low = mid
    fadd.d f5, f7, f0	//f5 = a + mid + 0
    beq x0, x0, bisection_loop
    
positive:
    ; if f(mid) >= 0: high = mid
    fadd.d f6, f7, f0
    beq x0, x0, bisection_loop
    
root:
    fsd f7, result(x0)     ; store result  
    addi x5, x0, s3
    ecall x1, x5, 4        ; output s3
    ecall x1, f7, 1        ; output result
  