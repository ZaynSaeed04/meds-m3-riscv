.data

message: .string "Hello MEDS"

.text
.globl main

main:

la a0 message
li a7 4

ecall

