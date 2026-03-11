// Name: Madiheh Mirtorabi      ID: 221276373

	ORG	0x0
a:	DD	0xAAAABBBBCCCCDDDD

	ORG	0x8
b:	DD	0x4444333322221111

	ORG	0x10

	lui	x10, a >> 12
        addi		x10, x10, a & 0xfff
        ld		x6, 0(x10)

        lui		x11, b >> 12
        addi		x11, x11, b & 0xfff
        ld		x7, 0(x11) 

	add	x12, x6, x7
	sub	x13, x6, x7
	sub	x14, x7, x6
	and	x15, x6, x7
	or	x16, x6, x7
	xor	x17, x6, x7
	xori	x18, x6, 0xfff    
	xori	x19, x7, 0xfff    
	
	