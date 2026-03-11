# Name: Madiheh Mirtorabi
# Student number: 221276373

# extern int bigcall(
#    int32_t one,
#    int64_t two,
#    int32_t three,
#    int64_t four,
#    int32_t five,
#    int64_t six,
#    int32_t seven,
#    int64_t eight,
#    int32_t nine
# );

# ARGUMENTS:
# a0 stores the argument 1 value
# a1 stores the low order value of argument 2 (int64)
# a2 stores the high order value of argument 2 (int64)
# a3 stores the argument 3 value
# a4 stores the low order value of argument 4 (int64)
# a5 stores the high order value of argument 4 (int64)
# a6 stores the argument 5 value
# a7 stores the low order value of argument 6 (int64)
# RETURNS:
# a0 the sum of all arguments

.global bigcall

.struct 0
svfp: .space 4     # Save register fp/s0
svra: .space 4     # Save register ra
.balign 8          # Make sz mod 8
sz = . - svfp

.text
bigcall:
    addi sp, sp, -sz    # Set sp for stack frame
    sw fp, svfp(sp)     # Save fp/s0
    sw ra, svra(sp)     # Save ra
    addi fp, sp, +sz    # Set fp = original sp

# ---
# TODO: Task 4.1
# Add your code here

    # Start with register arguments
    add a0, a0, a1      # one + two_low
    add a0, a0, a2      # + two_high  
    add a0, a0, a3      # + three
    add a0, a0, a4      # + four_low
    add a0, a0, a5      # + four_high
    add a0, a0, a6      # + five
    add a0, a0, a7      # + six_low

    # Now handle stack arguments using frame pointer
    # six_high is at 0(fp)
    lw t0, 0(fp)        # Load six_high (offset 0 from fp)
    add a0, a0, t0      # Add six_high

    # seven is at 4(fp)  
    lw t0, 4(fp)        # Load seven (offset 4 from fp)
    add a0, a0, t0      # Add seven

    # eight_low is at 8(fp)
    lw t0, 8(fp)        # Load eight_low (offset 8 from fp)
    add a0, a0, t0      # Add eight_low

    # eight_high is at 12(fp)
    lw t0, 12(fp)       # Load eight_high (offset 12 from fp)
    add a0, a0, t0      # Add eight_high

    # nine is at 16(fp)
    lw t0, 16(fp)       # Load nine (offset 16 from fp)
    add a0, a0, t0      # Add nine

# ---

    lw ra, svra(sp)     # Restore ra
    lw fp, svfp(sp)     # Restore fp/s0
    addi sp, sp, +sz    # Restore sp
    ret
