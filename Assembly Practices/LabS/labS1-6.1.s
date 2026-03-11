# Name: Madiheh Mirtorabi, Student number: 221276373

# extern unsigned struint(char const *text,bool *ok)

# ARGUMENTS:
# a0 char const *text (text to convert)
# a1 pointer to bool

# RETURNS:
# a0 unsigned value (when ok is true)
# ok:
# true, conversion successful
# false, conversion failed

.global struint
.text
struint:
    add t6, x0, a0      # t6 = ptr to text
    addi a0, x0, 0      # Accumulator for uint
    addi t2, x0, 0      # Digit count
    addi t4, x0, '0'
    addi t3, x0, '9'
    addi t1, x0, ' '
    addi t0, x0, 10

loop:
    lb t5, 0(t6)        # Load character
    beqz t5, nulbyt     # If null byte, check result
    
    # Check if space
    beq t5, t1, skip    # Skip spaces
    
    # Check if digit
    blt t5, t4, fail    # If less than '0', fail
    bgt t5, t3, fail    # If greater than '9', fail
    
    # Convert digit to value
    addi t5, t5, -48    # Convert ASCII to number
    
    # Multiply current result by 10 and add new digit
    mul a0, a0, t0      # result *= 10
    add a0, a0, t5      # result += digit
    
    addi t2, t2, 1      # Bump digit count
    j skip

skip: 
    addi t6, t6, 1      # ++text ptr
    j loop

nulbyt: 
    beqz t2, fail       # Fail if no digits
    addi t0, x0, 1
    sb t0, 0(a1)        # ok = true
    ret

fail: 
    addi t0, x0, 0
    sb t0, 0(a1)        # ok = false
    ret
