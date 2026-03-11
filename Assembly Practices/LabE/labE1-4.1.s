/* Name: Madiheh Mirtorabi ID: 221276373 */

.global _start

.text
_start:
    lui   x5, 0x1234
    slli  x5, x5, 4
    lui   x4, 0x5
    add   x5, x5, x4
    addi  x5, x5, 0x400
    addi  x5, x5, 0x400
    addi  x5, x5, 0x078


    lui   x6, 0x11223               
    addi  x6, x6, 0x344      

    add   x7, x5, x6

    mv    a0, x7
    ret
