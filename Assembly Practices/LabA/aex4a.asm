b20:	EQU	8000 >> 12
b12:	EQU	8000 & 0xfff

lui	x6, b20 + 1
addi	x5, x6, b12
