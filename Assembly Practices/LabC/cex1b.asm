msg1:   DC "Enter string: \0"
msg_pal: DC " is palindrome\0"
msg_npal: DC " is NOT palindrome\0"
STACK:  EQU 0x100000

        lui     sp, STACK>>12
        addi    x9, sp, 0           ; save original stack top

        ; Print prompt
        addi    x5, x0, msg1
        ecall   x1, x5, 4

        ; Read string and push characters to stack
        addi    x10, x0, 0          ; character count
input_loop:
        ecall   x6, x0, 12          ; read character
        addi    x7, x0, 10          ; newline
        beq     x6, x7, compare_prep
        
        ; Push to stack
        addi    sp, sp, -8
        sd      x6, 0(sp)
        addi    x10, x10, 1         ; increment count
        beq     x0, x0, input_loop

compare_prep:
        ; Now compare by popping from stack and checking against input
        addi    x11, x0, 0          ; counter for comparison

compare_loop:
        beq     x11, x10, is_palindrome  ; if we compared all chars, it's palindrome
        ; We need to re-read the string for comparison
        ; For simplicity, let's use a different approach
        
        ; Reset and read the string again for comparison
        addi    x5, x0, msg1
        ecall   x1, x5, 4           ; re-print prompt (user will need to re-enter)
        
        addi    x12, x0, 0          ; forward index
        addi    x13, sp, 0          ; stack pointer for popping
        
forward_loop:
        ecall   x14, x0, 12         ; read char again
        addi    x15, x0, 10
        beq     x14, x15, compare_chars
        
        ; Compare with stack
        ld      x15, 0(x13)
        addi    x13, x13, 8
        bne     x14, x15, not_palindrome
        
        addi    x12, x12, 1
        blt     x12, x10, forward_loop

compare_chars:
        beq     x12, x10, is_palindrome
        beq     x0, x0, not_palindrome

is_palindrome:
        addi    x5, x0, msg_pal
        ecall   x1, x5, 4
        beq     x0, x0, end

not_palindrome:
        addi    x5, x0, msg_npal
        ecall   x1, x5, 4

end:
        ebreak  x0, x0, 0