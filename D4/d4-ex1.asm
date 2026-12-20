.data
arr: .word 10, 20, 30, 40, 50

.text
.globl main

main:
    # --------------------------------
    # Test max(a0, a1)
    # --------------------------------

    li a0, 25             # First argument
    li a1, 40             # Second argument

    jal ra, max           # Call max

    # Print maximum (40)
    li a7, 1
    ecall

    # Print newline
    li a0, 10
    li a7, 11
    ecall

    # --------------------------------
    # Test sum_array(a0, a1)
    # --------------------------------

    la a0, arr            # a0 = array address
    li a1, 5              # a1 = array size

    jal ra, sum_array     # Call sum_array

    # Print sum (150)
    li a7, 1
    ecall

    # Exit
    li a7, 10
    ecall


# ====================================
# Function: max(a0, a1) -> a0
# ====================================

max:
    bge a0, a1, max_done  # If a0 >= a1, keep a0
    mv a0, a1             # Otherwise a0 = a1

max_done:
    ret


# ====================================
# Function: sum_array(a0, a1) -> a0
# ====================================

sum_array:
    li t0, 0              # Sum = 0
    mv t1, a0             # t1 = array pointer
    mv t2, a1             # t2 = element count

sum_loop:
    beqz t2, sum_done     # Stop if count = 0

    lw t3, 0(t1)          # Load current element
    add t0, t0, t3        # Sum += element

    addi t1, t1, 4        # Move to next word
    addi t2, t2, -1       # Decrease count

    j sum_loop

sum_done:
    mv a0, t0             # Return sum in a0
    ret

