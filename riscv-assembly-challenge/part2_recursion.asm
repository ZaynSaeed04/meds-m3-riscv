.data
    # Cache for Fibonacci values F(0) through F(20)
    # -1 means not calculated yet
    cache: .word -1, -1, -1, -1, -1
           .word -1, -1, -1, -1, -1
           .word -1, -1, -1, -1, -1
           .word -1, -1, -1, -1, -1
           .word -1

    msg0:  .asciz "fib(10) = "
    msg1:  .asciz "\nfib(15) = "
    msg2:  .asciz "\nfib(20) = "
    nl:    .asciz "\n"


.text
.globl main

main:

    # Test 1: fib(10)

    la a1, cache
    li a0, 10

    jal ra, fib

    mv s0, a0

    la a0, msg0
    li a7, 4
    ecall

    mv a0, s0
    li a7, 1
    ecall


    # Test 2: fib(15)

    la a1, cache
    li a0, 15

    jal ra, fib

    mv s0, a0

    la a0, msg1
    li a7, 4
    ecall

    mv a0, s0
    li a7, 1
    ecall


    # Test 3: fib(20)

    la a1, cache
    li a0, 20

    jal ra, fib

    mv s0, a0

    la a0, msg2
    li a7, 4
    ecall

    mv a0, s0
    li a7, 1
    ecall


    # Exit
    li a7, 10
    ecall


# FUNCTION: fib
#
# Inputs:
#   a0 = n
#   a1 = address of cache
#
# Output:
#   a0 = Fibonacci(n)
#
# Cache[n] stores the calculated answer.

fib:

    # Create stack frame (16 bytes)
    addi sp, sp, -16

    sw ra, 12(sp)        # Save return address
    sw s0, 8(sp)         # Save n
    sw s1, 4(sp)         # Save cache address

    mv s0, a0
    mv s1, a1


    # Base case: n == 0

    beq s0, zero, fib_zero


    # Base case: n == 1

    li t0, 1
    beq s0, t0, fib_one


    # Check cache[n]

    slli t0, s0, 2      # Offset = n * 4
    add t0, s1, t0       # Address of cache[n]

    lw t1, 0(t0)         # Read cache[n]

    li t2, -1
    bne t1, t2, cache_hit

    # Calculate fib(n-1)

    addi a0, s0, -1
    mv a1, s1

    jal ra, fib

    sw a0, 0(sp)         # Save fib(n-1)


    # Calculate fib(n-2)

    addi a0, s0, -2
    mv a1, s1

    jal ra, fib


    # Add both results

    lw t0, 0(sp)         # fib(n-1)
    add a0, a0, t0       # fib(n-1) + fib(n-2)


    # Store result in cache[n]

    slli t0, s0, 2
    add t0, s1, t0

    sw a0, 0(t0)


    j fib_return


# Base case: fib(0) = 0

fib_zero:

    li a0, 0
    j fib_return


# Base case: fib(1) = 1

fib_one:

    li a0, 1
    j fib_return


# Cache hit: return stored answer

cache_hit:

    mv a0, t1


# Restore registers and return

fib_return:

    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)

    addi sp, sp, 16

    ret
    