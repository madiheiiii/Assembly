b20:	EQU	6146 >> 12
b12:	EQU	6146 & 0xfff

lui	x6, (6146 >> 12) + 1
addi	x6, x6, (6146 & 0xfff)
addi	x5, x6, 3