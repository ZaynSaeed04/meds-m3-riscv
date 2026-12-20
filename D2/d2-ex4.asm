.data
a: .word 5, -3, 12, -20, 7, 0, -1, 19, -8, 4

.text
.globl main

main:

la t0, a #array pointer
lw t2, 0(t0) #current maximum
addi t0, t0, 4
li t1, 9 # remaining element

l:
beqz t1, d

lw t3, 0(t0) #current element

bge t2, t3, s

mv t2, t3

s:
addi t0, t0, 4
addi t1, t1, -1
j l


d:
mv a0, t2
li a7, 1
ecall

li a7, 10
ecall