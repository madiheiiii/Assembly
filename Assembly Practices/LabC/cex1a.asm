s1:	DC	"\nEnter an unsigner integer: \n"
STACK:  		EQU 0x100000
		lui     sp, STACK>>12
		add 	x9, sp, x0

		addi	x5, x0, s1
		ecall	x1, x5, 4
		ecall	x6, x0, 5
		add	x7, x6, x0

push:   		andi    x8, x7, 1      ; get last bit (0 or 1)
		addi 	sp, sp, -8		; make space in stack
		sd      x8, 0(sp)			;push
        		srli    x7, x7, 1      ; shift right (move next bit into LSB)
        		bne     x7, x0, push   ; repeat until x6 == 0

pop:
    
        		ld      x8, 0(sp)              ; pop bit
		addi    sp, sp, 8              ; move to next stored bit
        		ecall   x1, x8, 0              ; print the bit
        		bne     sp, x9, pop    ; until we reach original stack top

end:    		ebreak  x0, x0, 0      ; stop program
