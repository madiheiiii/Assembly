s1:	DC	"What is your name?\0"
s2:	DC	"Hello "
c1:	DC	"!"
	addi	x5,x0, s1	;x5 contains the address of s1
			  ; why not ld x5, s1(x0) and ecall x0, x5, 3
	addi	x6,x0,s2	;x6 contains the address of s2
	addi	x9,x0,c1	;x9 contains the address of c1
	ecall	x0,x5,4	;printing string existing at x5 
	ecall	x7,x0,9	;read string and save at x7
	ecall	x6,x6,4	;printing string at x9
	ecall	x7,x7,4 ;printing string at x7
	ecall	x9,x9,4	;could've used x9, x9, 3 if had ld x9,c1(x0) (why)
ebreak x0,x0,0