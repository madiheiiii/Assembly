b20:	EQU	8000 >> 12
b12:	EQU	8000 & 0xfff

lui	x6, b20 + 1
addi	x5, x6, b12
xori	x7, x5, -1
addi	x7, x7, 1
addi	x5, x7, 10