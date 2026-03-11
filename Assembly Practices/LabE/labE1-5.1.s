/* Name: Madiheh Mirtorabi ID: 221276373 */

.section .data
number: .word 0xA5A5A5A5     
result: .word 0

    .section .text
    .global _start

_start:
    la   t0, number         
    lw   t1, 0(t0)           
    li   t2, 0               # t2 = parity result (start at 0)gtbvf

parity_loop:
    beqz t1, done            
    andi t3, t1, 1           # t3 = t1 & 1
    xor  t2, t2, t3         
    srli t1, t1, 1           
    jal    t4, parity_loop        

done:

    # Return result in a0 so it's readable
    mv   a0, t2
    ret
