// Name: Madiheh Sadat Mirtorabi      ID: 221276373

b20:	EQU	23456 >> 12
b12:	EQU	23456 & 0xfff
b21:	EQU	12345 >> 12
b13:	EQU	12345 & 0xfff

lui	x6, b20 + 1
addi	x6, x6, b12
lui	x7, b21
addi	x7, x7, b13
sub	x5, x6, x7	