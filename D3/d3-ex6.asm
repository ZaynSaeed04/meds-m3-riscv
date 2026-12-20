.data
arr: .word 5, 2, 8, 1, 4
n:   .word 5

.text
.globl main

main:
    # Load number of elements
    lw t0, n

    # i = 0 (outer loop counter)
    li t1, 0

outer:
    # Stop when i >= n - 1
    addi t2, t0, -1
    bge t1, t2, print_arr

    # j = 0 (inner loop counter)
    li t3, 0

    # Inner loop limit = n - i - 1
    sub t4, t2, t1

    # Load array base address
    la t5, arr

inner:
    # Stop when j >= n - i - 1
    bge t3, t4, next_pass

    # Calculate address of arr[j]
    slli t6, t3, 2
    add a1, t5, t6

    # Load adjacent elements
    lw a2, 0(a1)           # arr[j]
    lw a3, 4(a1)           # arr[j+1]

    # If arr[j] <= arr[j+1], no swap
    ble a2, a3, no_swap

    # Swap adjacent elements
    sw a3, 0(a1)
    sw a2, 4(a1)

no_swap:
    # j++
    addi t3, t3, 1
    j inner

next_pass:
    # i++
    addi t1, t1, 1
    j outer

print_arr:
    # Print sorted array
    la t5, arr
    li t3, 0

print_loop:
    bge t3, t0, exit

    # Calculate address of arr[j]
    slli t6, t3, 2
    add a1, t5, t6

    # Print element
    lw a0, 0(a1)
    li a7, 1
    ecall

    # Print space
    li a0, 32
    li a7, 11
    ecall

    addi t3, t3, 1
    j print_loop

exit:
    li a7, 10
    ecall

