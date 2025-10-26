.text
.global main
@ Function that `main` should call
fib:
    @ Initialize the first two numbers in the sequence
    CMP r0, #0
    BXEQ lr @ if N is 0 output is 0
    MOV r1, #0  @ current
    MOV r2, #1  @ previous

    loop:
        MOV r3, r1 @ temporary
        ADD r1, r1, r2 @ new current
        MOV r2, r3 @ previous <- temporary
        SUBS r0, r0, #1 @ subtract 1 from N
        BNE loop @ loop if r0 is not 0
        @ done if r0 is zero

    
    MOV r0, r1 @ set register 0 (return) to current value
    BX lr

main:
    PUSH {lr} 
    MOV r0, #13
    BL fib
    MOV r1, r0
    LDR r0, =output_string
    BL printf 
    POP {lr}
    @ Always return properly to caller (even from main)
    BX lr
    


@ The 'data' section contains static data for our program
.data
output_string:
    .asciz "%d\n"
