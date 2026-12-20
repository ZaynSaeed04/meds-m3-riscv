.data
arr: .word 2, 5, 8, 12, 16, 23, 38, 56, 72, 91
n:   .word 10

.text
.globl main
main:
    # Read target value
    li a7, 5
    ecall
    mv t0, a0              # t0 = target

    # Initialize search bounds
    li t1, 0               # low = 0
    lw t2, n
    addi t2, t2, -1        # high = n - 1

    la t3, arr             # t3 = array base address

search:
    # If low > high, target not found
    blt t2, t1, not_found

    # mid = (low + high) / 2
    add t4, t1, t2
    srli t4, t4, 1         # t4 = mid

    # Calculate address of arr[mid]
    slli t5, t4, 2         # offset = mid * 4
    add t5, t3, t5
    lw t6, 0(t5)           # t6 = arr[mid]

    # Compare target with middle element
    beq t0, t6, found

    # If target < arr[mid], search left
    blt t0, t6, go_left

    # Otherwise search right
    addi t1, t4, 1         # low = mid + 1
    j search

go_left:
    addi t2, t4, -1        # high = mid - 1
    j search

found:
    # Print index
    mv a0, t4
    li a7, 1
    ecall
    j exit

not_found:
    # Print -1
    li a0, -1
    li a7, 1
    ecall

exit:
    li a7, 10
    ecall

