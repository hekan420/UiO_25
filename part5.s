@ The two numbers we want to add
num1:   .word   0x43114000
num2:   .word   0x42904000
mantMask:   .word   0xff800000 @ 1111 1111 1000 0...
mantLead:   .word   0x00800000 @ 0000 0000 1000 0...


.text
.global main
main:
    @ Load numbers
    LDR r0, num1
    LDR r1, num2
    
    @ exponent masking
    @ remove sign bit
    LSL r2, r0, #1 
    LSL r3, r1, #1 
    @ shift away mantissa 
    LSR r2, r2, #24 
    LSR r3, r3, #24 
    @ shift distance for smallest number
    CMP r2, r3
    MOVGE r12, r2 @ saving biggest exponent
    SUBGE r2, r2, r3 @ num1 larger or equal exponent
    MOVLT r12, r3 @ saving biggest exponent
    SUBLT r2, r3, r2 @ num2 larger exponent

    @ mantissa masking
    LDR r3, mantMask
    BIC r0, r0, r3
    BIC r1, r1, r3
    @insert implicit leading 1 in mantissa
    LDR r3, mantLead
    ORR r0, r0, r3
    ORR r1, r1, r3
    @ shift smaller number mantissa
    LSRGE r1, r1, r2
    LSRLT r0, r0, r2
    @ add mantissas
    ADD r0, r0, r1

    @ Check if carry out
    LSRS r1, r0, #24
    @ shift if carry out not zero
    LSRNE r0, r0, #1
    @ remove leading bits if carry out is zero
    LDREQ r3, mantMask
    BICEQ r0, r0, r3
    
    @ shift back exponent
    LSL r12, #23
    @ combine with largest exponent
    @ overflow from mantissa automatically added to exponent
    ADD r0, r0, r12



    @ When done, return
    BX lr
