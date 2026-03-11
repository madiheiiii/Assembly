s1:	DC	"enter an integer value:"
s2:	DC	"enter a memory address:"

	addi	x28, x0, s1
	addi	x29, x0, s2

loop:
	ecall	x0, x28, 4 ; /printing characters
	ecall	x6, x0, 5  ; //receiving the integer
	ecall	x0, x29, 4	;//printing chars
	ecall	x7, x0, 7;
	
	sd	x6, 0(x7)
	beq	x0, x0, loop