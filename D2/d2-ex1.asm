.text
.globl main
main:

li t0, 12
li t1, 64

slli t0, t0, 3
srli t1, t1, 2

sub a0, t0, t1

li a7, 1
ecall

li a7, 10
ecall