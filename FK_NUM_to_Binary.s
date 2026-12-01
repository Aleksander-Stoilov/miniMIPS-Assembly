# This program realizes a stack, and turns a decimal number to binary number.
.data
fk_num:.word 124017
a: .asciiz "124017 to binary -> "
.globl main
.ent main
.text

main:
lw $s0, fk_num
addi $t2, $t2, 2
addi $t6, $zero, 0

la $a0, a
li $v0, 4
syscall

loop1:
div $s0, $t2 # t2 const - 2
mfhi $t0 # remainder from division
mflo $t1 # result from division
move $s0, $t1 # copy t1 to s0
addi $t6, $t6, 1
sw $t0, 0($sp) # Store t0 on the stack
addi $sp, $sp, 4 # Increment stack pointer
beqz $t1, print # if result == 0; print binary num 

j loop1 # else loop

print: 
beqz $t6, exit
# Load the last value we wrote to t3
sub $sp, $sp, 4 # Decrement stack ptr
lw $t3, 0($sp)

# print t3
move $a0, $t3 
li $v0, 1
syscall

# If t5 == t3 exit. Because we are at the top of the stack
sub $t6, $t6, 1
# else print
j print

exit:
li $v0, 10
syscall
.end main
