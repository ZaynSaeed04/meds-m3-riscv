.text
.globl main

main:
li a7, 5
ecall

mv t0, a0

li t1, 0
li t2, 1

loop:
bgt t2, t0, done
add t1, t1, t2
addi t2, t2, 1
j loop

done:
mv a0, t1

li a7, 1
ecall

li a7, 10
ecall