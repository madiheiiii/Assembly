exp: DC "12+34-*\0"      //(1+2)*(3-4) = -3

STACK: EQU 0x100000
lui sp, STACK>>12

addi x6, x0, exp      //x6 = expression pointer
addi x7, x0, 0      // i = 0

loop1:
lb x7, 0(x6)      //load the binary character into x7
beq x7, x0, done       //if null terminator, done

addi x8, x0, 48      // '0'
addi x9, x0, 57      // '9'
blt x7, x8, is_operator
addi x10, x0, 58
bge x7, x10, is_operator

addi x7, x7, -48      //convert ASCII to number
sd x7, 0(sp)
addi sp, sp, -8
jal x0, next_char

is_operator:
addi sp, sp, 8
ld x28, 0(sp)      //second operand
addi sp, sp, 8
ld x29, 0(sp)      //first operand

addi x10, x0, 43      //'+'
beq x7, x10, do_add
addi x10, x0, 45      //'-'
beq x7, x10, do_sub
addi x10, x0, 42      //'*'
beq x7, x10, do_mul
addi x10, x0, 47      //'/'
beq x7, x10, do_div

do_add:
add x30, x29, x28
jal x0, push_result

do_sub:
sub x30, x29, x28
jal x0, push_result

do_mul:
mul x30, x29, x28
jal x0, push_result

do_div:
div x30, x29, x28

push_result:
sd x30, 0(sp)
addi sp, sp, -8

next_char:
addi x6, x6, 1
jal x0, loop1

done:
addi sp, sp, 8
ld x5, 0(sp)      //final result in x5
ecall x0, x5, 0      //print result

ebreak x0, x0, 0