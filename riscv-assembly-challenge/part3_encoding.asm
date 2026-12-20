.data
instructions:
    .word 0x007302B3      # R: add x5, x6, x7
    .word 0xFF448413      # I: addi x8, x9, -12
    .word 0x00A5AA23      # S: sw x10, 20(x11)
    .word 0x00D60863      # B: beq x12, x13, +16
    .word 0x12345737      # U: lui x14, 0x12345
    .word 0x020007EF      # J: jal x15, +32

newline: .asciz "\n"
space:   .asciz " "

.text
.globl main

main:
    la s0, instructions
    li s1, 6

loop:
    beqz s1, exit

    # Load current 32-bit machine instruction
    lw t0, 0(s0)

    # Extract opcode: bits [6:0]
    andi t1, t0, 0x7F

    # Extract bits [11:7]
    srli t2, t0, 7
    andi t2, t2, 0x1F

    # Extract bits [19:15]
    srli t3, t0, 15
    andi t3, t3, 0x1F

    # Extract bits [14:12]
    srli t4, t0, 12
    andi t4, t4, 0x07

    # Print machine instruction
    mv a0, t0
    li a7, 34
    ecall

    # Print separator
    li a7, 4
    la a0, space
    ecall

    # Print opcode
    mv a0, t1
    li a7, 1
    ecall

    li a7, 4
    la a0, space
    ecall

    # Print bits [11:7]
    mv a0, t2
    li a7, 1
    ecall

    li a7, 4
    la a0, space
    ecall

    # Print bits [19:15]
    mv a0, t3
    li a7, 1
    ecall

    li a7, 4
    la a0, space
    ecall

    # Print bits [14:12]
    mv a0, t4
    li a7, 1
    ecall

    # Print newline
    li a7, 4
    la a0, newline
    ecall

    # Move to next instruction
    addi s0, s0, 4
    addi s1, s1, -1

    j loop

exit:
    li a7, 10
    ecall

