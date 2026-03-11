# Name: Madiheh Mirtorabi, ID: 221276373 */
    .section .data
    # Example weights
weights: 
    .word 2, -3, 5, -1, 4, 3, -2, 7, -6, 1

    # Example inputs  
inputs: 
    .word 1, 0, 1, 1, 0, 1, 0, 1, 0, 1

bias: 
    .word 1

student_id: 
    .word 12   

    .section .text
    .global compute_neuron

compute_neuron:
    # Initialize registers
    la a0, weights      # a0 = weights address
    la a1, inputs       # a1 = inputs address
    la a2, bias         # a2 = bias address
    lw a2, 0(a2)        # a2 = bias value
    li a3, 0            # a3 = sum = 0
    li a4, 0            # a4 = i = 0
    li a5, 10           # a5 = n = 10

loop:
    # Check if done
    bge a4, a5, done_loop
    
    # Calculate weight address: t0 = a0 + (a4 * 4)
    slli t0, a4, 2      # t0 = i * 4
    add t0, a0, t0      # t0 = weights + (i * 4)
    lw t1, 0(t0)        # t1 = weight[i]
    
    # Calculate input address: t2 = a1 + (a4 * 4)
    slli t2, a4, 2      # t2 = i * 4
    add t2, a1, t2      # t2 = inputs + (i * 4)
    lw t3, 0(t2)        # t3 = input[i]
    
    # Multiply using repeated addition (since mul may not be available)
    li t4, 0            # t4 = product = 0
    beqz t3, skip_mult  # if input is 0, skip multiplication
    
mult_loop:
    add t4, t4, t1      # product += weight
    addi t3, t3, -1     # input--
    bnez t3, mult_loop  # continue if input > 0
    
skip_mult:
    add a3, a3, t4      # sum += product
    
    # Increment counter
    addi a4, a4, 1
    j loop

done_loop:
    # Add bias to sum
    add a3, a3, a2      # sum += bias
    
    # Load student ID
    la t0, student_id
    lw t1, 0(t0)        # t1 = student_id
    
    # Check if student ID is odd or even
    andi t2, t1, 1      # t2 = student_id & 1
    beqz t2, do_or      # if even, do OR
    
do_and:
    and a0, a3, t1      # result = sum & student_id
    j finish
    
do_or:
    or a0, a3, t1       # result = sum | student_id
    
finish:
    ret
