.text
.globl main

main:
    # Test power(2, 10)
    li a0, 2              # Base = 2
    li a1, 10             # Exponent = 10

    jal ra, power        # Call power(2,10)

    # Print result
    li a7, 1
    ecall

    # Exit
    li a7, 10
    ecall


# ====================================
# Function: power(base, exp) -> a0
# ====================================

power:
    # Negative exponent is not supported
    bltz a1, invalid

    # Base case: base^0 = 1
    beqz a1, base_case

    # Allocate 16-byte stack frame
    addi sp, sp, -16

    # Save return address and base
    sw ra, 12(sp)
    sw a0, 8(sp)

    # Recursive call: power(base, exp-1)
    addi a1, a1, -1
    jal ra, power

    # Restore original base
    lw t0, 8(sp)

    # result = base * recursive_result
    mul a0, a0, t0

    # Restore return address
    lw ra, 12(sp)

    # Release stack frame
    addi sp, sp, 16

    ret


base_case:
    # Any base raised to power 0 = 1
    li a0, 1
    ret


invalid:
    # Return -1 for negative exponent
    li a0, -1
    ret
