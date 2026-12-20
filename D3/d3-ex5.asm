.data
value: .word 100

.text
.globl main

main:
    li t0, 10             # Load immediate
    li t1, 20             # Load immediate

    mv t2, t0             # Copy t0 into t2
    add t3, t2, t1        # Add t2 and t1

    la t4, value          # Load address of value

    lw t5, 0(t4)          # Load value from memory

    j exit                # Unconditional jump

exit:
    li a7, 10
    ecall

    ret
