// Madiheh Mirtorabi, 221276373

prompt:		DC	"Enter n: \0"

		addi 	sp, x0, 0      //sp initialization
		addi	x6, x0, prompt
		ecall 	x0, x6, 4      //print prompt
		ecall	x5, x0, 5      //read n
    
		addi	x10, x5, 0      //n
		addi	x11, x0, 0      //a = 0
		addi	x12, x0, 1      //b = 1
		jal	x1, fib

		ecall	x0, a0, 0      //print fibonacci(n)
		ebreak	x0, x0, 0

fib:
//Base cases
		addi	x6, x0, 0
		beq	x10, x6, return_a      //if n == 0 return a
		addi	x6, x0, 1
		beq	x10, x6, return_b      //if n == 1 return b

//Recursive case: fib(n-1, b, a+b)
		sd	x1, -8(sp)
		addi	sp, sp, -8

		addi	x7, x11, 0      //temp = a
		addi	x11, x12, 0      //new a = b
		add	a2, x7, a2      //new b = a + b
		addi	x10, x10, -1      //n = n - 1

		jal	x1, fib

		addi	sp, sp, 8
		ld	x1, -8(sp)

return_b:		addi 	x10, x12, 0      //return b
		jalr 	x0, 0(x1)

return_a:		addi 	x10, x11, 0      //return a
		jalr 	x0, 0(x1)