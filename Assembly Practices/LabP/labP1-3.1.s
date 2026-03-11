# Name: Madiheh Mirtorabi, ID: 221276373
    .section .data
    .global blink_count
blink_count: .word 03  

    .section .text
    .global get_blink_count

get_blink_count:
    # Load the blink_count value and return it
    la a0, blink_count    # Load address of blink_count into a0
    lw a0, 0(a0)          # Load value into return register a0
    ret                   # return with blink_count value in a0 register
