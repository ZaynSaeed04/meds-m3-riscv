.text
.globl main

main:
    addi a0, zero, 3
    addi a1, zero, 8

    add a2, a1, a0

    mv a0, a2
    li a7, 1
    ecall

    li a7, 10
    ecall