# Name: Madiheh Mirtorabi
# ID: 221276373

# extern int strlen32(char const *s)
#
# ARGUMENTS:
# a0 Pointer to string
#
# RETURNS:
# a0 (int) string length

.global strlen32
.text
strlen32:
    add t0, x0, a0      # t0 = char const *ptr (copy string pointer from a0 to t0)
    addi a0, x0, 0      # initialize length counter to 0

loop: 
    lb t1, 0(t0)        # t1 = *ptr (load one character from the string)
    beqz t1, end        # Branch if Null byte (checks for the end of the string null terminator)
    
    # Increment strlen
    addi a0, a0, 1 # length++
    
    addi t0, t0, 1      # ++ptr (increment pointer to the next character)
    j loop              # unconditional jump back to the loop

end:
    ret
