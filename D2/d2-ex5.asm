.data
w: .word 0xDEADBEEF

.text
.globl main
main:

la s0, w
lw a0, 0(s0)
jal p

lh a0, 0(s0)
jal p

lh a0, 2(s0) # 2 means its AD ( so it starts from AD) like now its DEAD alos see lh sign extexts so that why ffffdead
jal p

lb a0, 0(s0)
jal p


#next part
li s1, 0
li s2, 4

l:
add t0, s0, s1 #here in t0 comes 1001_0000
lbu a0, 0(t0)
jal p

addi s1, s1, 1
blt s1, s2, l

li a7, 10
ecall

p:
li a7, 34
ecall

li a0, 10
li a7, 11
ecall
ret