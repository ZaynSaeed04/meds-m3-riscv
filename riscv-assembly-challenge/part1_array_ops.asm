.data
    # Array containing 12 signed integers
    array: .word 12, -5, 8, -20, 15, 0, -3, 7, 25, -10, 4, -1

    # Output messages
    msg_sum:      .asciz "Sum: "
    msg_min:      .asciz "\nMinimum: "
    msg_max:      .asciz "\nMaximum: "
    msg_negative: .asciz "\nNegative count: "
    newline:      .asciz "\n"


.text
.globl main

main:

    # Call sum_array(array, 12)

    la a0, array          # a0 = address of array
    li a1, 12             # a1 = number of elements

    jal ra, sum_array     # Call function
                          # Result returned in a0

    mv s0, a0             # Save result in s0

    # Print "Sum: "
    la a0, msg_sum
    li a7, 4
    ecall

    # Print sum
    mv a0, s0
    li a7, 1
    ecall


    # Call find_min(array, 12)

    la a0, array
    li a1, 12

    jal ra, find_min

    mv s0, a0

    # Print "Minimum: "
    la a0, msg_min
    li a7, 4
    ecall

    # Print minimum
    mv a0, s0
    li a7, 1
    ecall


    # Call find_max(array, 12)

    la a0, array
    li a1, 12

    jal ra, find_max

    mv s0, a0

    # Print "Maximum: "
    la a0, msg_max
    li a7, 4
    ecall

    # Print maximum
    mv a0, s0
    li a7, 1
    ecall


    # Call count_negative(array, 12)

    la a0, array
    li a1, 12

    jal ra, count_negative

    mv s0, a0

    # Print "Negative count: "
    la a0, msg_negative
    li a7, 4
    ecall

    # Print negative count
    mv a0, s0
    li a7, 1
    ecall


    # Exit program
    li a7, 10
    ecall


# FUNCTION 1: sum_array


sum_array:

    li t0, 0              # t0 = sum
    li t1, 0              # t1 = index

sum_loop:

    bge t1, a1, sum_done # If index >= size, exit

    lw t2, 0(a0)          # Load current array element
    add t0, t0, t2        # sum = sum + element

    addi a0, a0, 4        # Move pointer to next word
    addi t1, t1, 1        # index++

    j sum_loop

sum_done:

    mv a0, t0             # Return sum in a0
    ret


# FUNCTION 2: find_min

find_min:

    lw t0, 0(a0)          # Initialize minimum = array[0]

    li t1, 1              # Start from index 1
    addi a0, a0, 4        # Point to array[1]

min_loop:

    bge t1, a1, min_done # If index >= size, exit

    lw t2, 0(a0)          # Load current element

    bge t2, t0, min_skip # If current >= min, skip

    mv t0, t2             # Update minimum

min_skip:

    addi a0, a0, 4        # Move to next element
    addi t1, t1, 1        # index++

    j min_loop

min_done:

    mv a0, t0             # Return minimum
    ret


# FUNCTION 3: find_max

find_max:

    lw t0, 0(a0)          # Initialize maximum = array[0]

    li t1, 1              # Start from index 1
    addi a0, a0, 4        # Point to array[1]

max_loop:

    bge t1, a1, max_done # If index >= size, exit

    lw t2, 0(a0)          # Load current element

    ble t2, t0, max_skip # If current <= max, skip

    mv t0, t2             # Update maximum

max_skip:

    addi a0, a0, 4        # Move to next element
    addi t1, t1, 1        # index++

    j max_loop

max_done:

    mv a0, t0             # Return maximum
    ret


# FUNCTION 4: count_negative

count_negative:

    li t0, 0              # t0 = negative count
    li t1, 0              # t1 = index

negative_loop:

    bge t1, a1, negative_done

    lw t2, 0(a0)          # Load current element

    bge t2, zero, not_negative
                          # If element >= 0, skip

    addi t0, t0, 1        # negative count++

not_negative:

    addi a0, a0, 4        # Move to next element
    addi t1, t1, 1        # index++

    j negative_loop

negative_done:

    mv a0, t0             # Return count
    ret
