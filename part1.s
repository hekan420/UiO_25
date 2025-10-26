.text
.global main

@ Main function of program
main:
    @ First load the desired Fibonacci number
    MOV r0, #13 @ N
    @ Initialize the first two numbers in the sequence
    MOV r1, #0  @ current
    MOV r2, #1  @ previous

@ Loop will do the main work calculating the Fibonacci sequence
loop:
    SUBS r0, r0, #1 @ subtract 1 from N
    BEQ done @ done if r0 is zero
    MOV r3, r1 @ temporary
    ADD r1, r1, r2 @ new current
    MOV r2, r3 @ previous <- temporary
    B loop @ loop if r0 is not zero
done:
    MOV r0, r1 @ set register 0 (return) to current value

@ To be a good citizen we branch (and exchange) on the lr register
@ to return to the caller
exit:
    BX lr