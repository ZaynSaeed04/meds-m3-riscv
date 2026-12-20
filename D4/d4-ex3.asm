.text
.globl main

main:
    # Set test values in saved registers
    li s0, 111
    li s1, 222

    li a0, 10              # Argument for funcA
    jal ra, funcA          # Call funcA

    # Print returned result (40)
    li a7, 1
    ecall

    # Print s0 to verify it is still 111
    li a0, 10
    li a7, 11
    ecall

    mv a0, s0
    li a7, 1
    ecall

    # Print s1 to verify it is still 222
    li a0, 10
    li a7, 11
    ecall

    mv a0, s1
    li a7, 1
    ecall

    li a7, 10
    ecall


# ====================================
# funcA(a0) -> a0
# Calls funcB
# ====================================

funcA:
    # Allocate 16-byte stack frame
    addi sp, sp, -16

    # Save return address and s0
    sw ra, 12(sp)
    sw s0, 8(sp)

    # Preserve original argument in s0
    mv s0, a0

    # Pass (original argument + 5) to funcB
    addi a0, s0, 5
    jal ra, funcB

    # Add original argument to funcB result
    add a0, a0, s0

    # Restore saved registers
    lw s0, 8(sp)
    lw ra, 12(sp)

    # Release stack frame
    addi sp, sp, 16

    ret


# ====================================
# funcB(a0) -> a0
# ====================================

funcB:
    # Allocate stack frame
    addi sp, sp, -16

    # Save s1 because we will modify it
    sw s1, 8(sp)

    # Preserve input in s1
    mv s1, a0

    # Return input * 2
    slli a0, s1, 1

    # Restore s1
    lw s1, 8(sp)

    # Release stack frame
    addi sp, sp, 16

    ret
