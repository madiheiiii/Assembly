
str1:   DC "sample text\0"
STACK:  EQU 0x100000

        lui     sp, STACK>>12
        addi    a2, x0, str1+6      ; delete position
        addi    a3, x0, 3           ; delete 3 chars
        jal     x1, delch
        addi    x6, x0, str1
        ecall   x0, x6, 4
        ebreak  x0, x0, 0

; Non-stack delch procedure using additional registers
delch:  addi    x5, x1, 0           ; save return address in x5
        addi    x6, a2, 0           ; save position in x6
        addi    x7, a3, 0           ; save count in x7

delch_loop:
        beq     x7, x0, delch_done
        addi    a2, x6, 0
        jal     x1, delch1
        addi    x7, x7, -1
        beq     x0, x0, delch_loop

delch_done:
        jalr    x0, 0(x5)           ; return using saved address

; Original delch1 procedure
delch1: 	lb      x8, 0(a2)
loop1:  	beq     x8, x0, end1
        	lb      x8, 1(a2)
        	sb      x8, 0(a2)
        	addi    a2, a2, 1
        	jal     x0, loop1
end1:   	jalr    x0, 0(x1)