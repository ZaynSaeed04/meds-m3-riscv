.data
a: .word 3, 7, 1, 9, 4, 6, 2, 8

.text
.globl main

main:
la t0, a
li t1, 8
li t2, 0

l:

beqz t1, d

lw t3, 0(t0)
add t2, t2, t3
addi t0, t0, 4 #pointer arthematic
addi t1, t1, -1

j l


d:
mv a0, t2
li a7, 1
ecall

li a7, 10
ecall
