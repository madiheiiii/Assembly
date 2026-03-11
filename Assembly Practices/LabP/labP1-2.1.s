# Name: Madiheh Mirtorabi, ID: 221276373
    .section .data
    .global led_state    # Make led_state globally accessible
led_state: .word 0

    .section .text
    .global toggle_led   # Make toggle_led globally accessible

toggle_led:
    # Load current led_state address (put memory address of led_state into register t0)
    la t0, led_state
    
    # Load current value, load 32-bit value from address in t0 into register t1
    lw t1, 0(t0)
    
    # Toggle the value (0->1, 1->0)
    xori t1, t1, 1
    
    # Store back to led_state (storing from t1 back into memory at t0)
    sw t1, 0(t0)
    
    ret
