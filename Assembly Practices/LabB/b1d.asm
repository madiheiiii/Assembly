sd	x0, 4(x0) 
// in this example because we're attempting to write an 8 byte
// word starting at address 4 and 4 is not divisible by 8, we get
// to a problem