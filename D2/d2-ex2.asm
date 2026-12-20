.text
.globl main
main:

li s0, 0xDEADBEEF
andi a0, s0, 0xFF
jal p

#can also use jal ra, p

srli a0, s0, 8
andi a0, a0, 0xFF
jal p

srli a0, s0, 16
jal p

li a7, 10
ecall

p:
li a7, 34
ecall

#these 3 lines print the newline 
li a0, 10
li a7, 11
ecall


ret
