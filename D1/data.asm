.data
my_array: .word 10, 20, 30, 40, 50
message: .string " Hello MEDS!"

.text
.globl main
main:
la t0, my_array
lw t1, 0(t0)
lw t2, 4(t0)
add a0, t1, t2

li a7, 1
ecall

la a0, message

li a7, 4
ecall


li a7, 10
ecall