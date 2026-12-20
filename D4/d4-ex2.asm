
.text
.globl main

main:
    li a0, 10             # Input n = 10

    jal ra, fib           # Call fib(10)

    # Print result
    li a7, 1
    ecall

    # Exit
    li a7, 10
    ecall


# ====================================
# Recursive function: fib(n) -> a0
# ====================================

fib:
    # Base case: n == 0
    beqz a0, fib_zero

    # Base case: n == 1
    li t0, 1
    beq a0, t0, fib_one

    # Create stack frame (12 bytes)
    addi sp, sp, -12

    # Save return address and original n
    sw ra, 8(sp)
    sw a0, 4(sp)

    # First recursive call: fib(n-1)
    addi a0, a0, -1
    jal ra, fib

    # Save result of fib(n-1)
    sw a0, 0(sp)

    # Second recursive call: fib(n-2)
    lw a0, 4(sp)          # Restore original n
    addi a0, a0, -2
    jal ra, fib

    # Add fib(n-1) + fib(n-2)
    lw t0, 0(sp)
    add a0, a0, t0

    # Restore return address
    lw ra, 8(sp)

    # Release stack frame
    addi sp, sp, 12

    ret

fib_zero:
    li a0, 0
    ret

fib_one:
    li a0, 1
    ret

