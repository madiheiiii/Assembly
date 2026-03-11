str1: DC "Madiheh \0"
str2: DC "Mirtorabi\0"

STACK: EQU 0x100000
lui sp, STACK>>12

addi a2, x0, str1      // destination string
addi a3, x0, str2      // source string to append

jal x1, appch
addi x6, x0, str1
ecall x0, x6, 4

ebreak x0, x0, 0

appch:
sd x1, 0(sp)
sd s0, -8(sp)
sd s1, -16(sp)
addi sp, sp, -24

addi s0, a2, 0      //save dest
addi s1, a3, 0      //save src

addi a2, s0, 0
jal x1, lench
addi a2, s0, 0
add a2, a2, a0      //a2 = end of dest string

addi a3, s1, 0
jal x1, insch

addi sp, sp, 24
ld x1, 0(sp)
ld s0, -8(sp)
ld s1, -16(sp)
jalr x0, 0(x1)

lench:
addi a0, x0, 0      //length counter
lench_loop:
lb x5, 0(a2)
beq x5, x0, lench_done
addi a0, a0, 1
addi a2, a2, 1
jal x0, lench_loop

lench_done:
jalr x0, 0(x1)

insch:
sd x1, 0(sp)
sd s0, -8(sp)
sd s1, -16(sp)
addi sp, sp, -24
addi s0, a2, 0
addi s1, a3, 0

insch_loop:
lb a3, 0(s1)
beq a3, x0, insch_done
jal x1, insch1
addi s0, s0, 1
addi a2, s0, 0
addi s1, s1, 1
jal x0, insch_loop

insch_done:
addi sp, sp, 24
ld x1, 0(sp)
ld s0, -8(sp)
ld s1, -16(sp)
jalr x0, 0(x1)

insch1:
lb x5, 0(a2)
sb a3, 0(a2)
addi a3, x5, 0
addi a2, a2, 1
bne a3, x0, insch1
sb a3, 0(a2)
jalr x0, 0(x1)