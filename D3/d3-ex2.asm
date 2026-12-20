.text
.globl main
main:
    # Read N
    li a7, 5
    ecall
    mv t0, a0              # t0 = N

    # Handle negative input
    bltz t0, invalid

    # Initialize factorial = 1
    li t1, 1               # t1 = result
    li t2, 1               # t2 = loop counter

loop:
    # Stop when counter > N
    bgt t2, t0, done

    # result = result * counter
    mul t1, t1, t2

    # Increment counter
    addi t2, t2, 1

    j loop

done:
    # Print factorial
    mv a0, t1
    li a7, 1
    ecall
    j exit

invalid:
    # Negative factorial is not supported
    li a0, -1
    li a7, 1
    ecall

exit:
    li a7, 10
    ecall
