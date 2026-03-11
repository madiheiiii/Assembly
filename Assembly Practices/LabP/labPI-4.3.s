# Madiheh Mirtorabi, 221276373

# 1) in the original: addi x3, x3, x0 -> redundant, moving from line 25 earlier to avoid occupation of x3
# 2) renamed registers for address calculation to x20 and x21 since they're free and temporary registered that are not used anywhere else in this code
# 3) separated dependent instructions by inserting independent ones between them, moved loads earlier, chedule instructions to maximize parallel execution
.data
a:    .word 12, 11, 13, 14, 19, 21, 61
b:    .word 1, 2, 3, 5, 9, 10, 5
N:    .word 28    # array size 7 x 4bytes = 28

.text
auipc x3, 0x10000    
auipc x4, 0x10000    
auipc x5, 0x10000    
addi x4, x4, -4
addi x5, x5, 20

# Load array size early to avoid hazard with x3
lw x6, 56(x3)        # moved up from line 25

loop_head:
    # Calculate addresses with independent registers
    add x20, x5, x11   # use x20 instead of x12
    lw x14, 0(x20)     # b[x11]
    
    add x21, x4, x11   # use x21 instead of x13  
    lw x15, 0(x21)     # a[x11]
    
    # Compute sum
    add x10, x15, x14
    addi x10, x10, 1
    
    # Check if odd/even (x10 % 2 == 0)
    andi x7, x10, 1    # x7 = x10 & 1 (0 if even, 1 if odd) -> checking LSB
    beq x7, x0, even   # branch if even (branching on x7 and not x10)
    
    # ODD branch: a[x11] = 2*b[x11], b[x11] = 5
    add x23, x14, x14  # x23 = 2*b[x11]
    sw x23, 0(x21)     # store to a[x11]


    #in the original we'd do b[x11] + 5 - b[x11], while we can do it in a simpler way
    addi x24, x0, 5    # b[x11] = 5
    sw x24, 0(x20)
    jal loop_end
    
even:
    # EVEN branch: a[x11] = 1, b[x11] = b[x11]²
    addi x23, x0, 1    # resetting, a[x11] = 1
    sw x23, 0(x21)
    
    mul x24, x14, x14  # b[x11] = b[x11]²
    sw x24, 0(x20)
    
loop_end:
    addi x10, x0, 0    # reset x10
    addi x11, x11, 4   # increment index
    bne x6, x11, loop_head
