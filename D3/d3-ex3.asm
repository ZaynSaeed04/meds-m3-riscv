
.data
arr: .word 10, 20, 30, 40, 50
n:   .word 5

.text
.globl main
main:
    # Load array base address
    la t0, arr             # t0 = left pointer

    # Calculate address of last element
    lw t1, n               # t1 = number of elements
    addi t1, t1, -1        # t1 = n - 1
    slli t1, t1, 2         # offset = (n-1)*4
    add t1, t0, t1         # t1 = right pointer

reverse:
    # Stop when left >= right
    bge t0, t1, print_arr

    # Load left and right values
    lw t2, 0(t0)           # t2 = arr[left]
    lw t3, 0(t1)           # t3 = arr[right]

    # Swap values
    sw t3, 0(t0)           # arr[left] = arr[right]
    sw t2, 0(t1)           # arr[right] = arr[left]

    # Move pointers inward
    addi t0, t0, 4         # next left element
    addi t1, t1, -4        # previous right element

    j reverse

print_arr:
    # Start printing from beginning
    la t0, arr
    lw t1, n               # remaining elements

print_loop:
    beqz t1, exit

    # Print current element
    lw a0, 0(t0)
    li a7, 1
    ecall

    # Print a space
    li a0, 32
    li a7, 11
    ecall

    # Advance pointer and decrease count
    addi t0, t0, 4
    addi t1, t1, -1

    j print_loop

exit:
    li a7, 10
    ecall

