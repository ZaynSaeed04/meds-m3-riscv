.data
e: .string "Even"
o: .string "Odd"

.text
.globl main

main:
li a7, 5
ecall

andi t0, a0, 1
beqz t0, ev

la a0, o

j print

ev:
la a0, e

print:
li a7, 4
ecall

li a7, 10
ecall
