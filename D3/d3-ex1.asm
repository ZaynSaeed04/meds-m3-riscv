.data
pos_msg: .asciz "Positive\n"
neg_msg: .asciz "Negative\n"
zero_msg: .asciz "Zero\n"

.text
.globl main
main:
    # Read integer N
    li a7, 5
    ecall
    mv t0, a0              # t0 = N

    # Check if N > 0
    bgtz t0, positive

    # Check if N < 0
    bltz t0, negative

    # If neither, N must be zero
    la a0, zero_msg
    j print_msg

positive:
    la a0, pos_msg
    j print_msg

negative:
    la a0, neg_msg

print_msg:
    # Print selected string
    li a7, 4
    ecall

    # Exit
    li a7, 10
    ecall

