//Name: Madiheh Mirtorabi        ID: 221276373

dir: 
	DC	"John"
	DC	"11111"
	DC	"Nick"
	DC	"22222"
	DC	"Sara"
	DC	"11111"
	DC	"Nick"
	DC	"33333"
	DD	0

s1: 	DC 	"\nEnter a phone or a name \nto search for:" ;-----main message
	
	addi	x30,x0,s1 ;loading the string

loop:	addi	x9,x0,0 ;Need a counter to search through the variables
	ecall	x0,x30,4 ;Output the main message
	ecall	x6,x0,8 	;Recieveing the number or name

name:	ld 	x10,0(x9) 	;starting to load things into the base of the dir
	beq	x10, x0, loop
	bne	x6,x10,num	;if we load 0 end the program

	ecall	x8, x10, 3
	ld	x10, 8(x9)
	ecall	x7, x10, 3
	addi	x9, x9, 16
	jal	x0, name

num:
	ld	x11, 8(x9)
	bne	x6, x11, final
	ecall	x5, x10, 3
	ecall	x0, x11, 3

final:	addi	x9,x9,16
	jal	x0, name

