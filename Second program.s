.data
array: .word 13, 4, 16, 61, 28
.word 24, 58, 11, 26, 41
.word 19, 7, 38, 12, 13
len: .word 15
hdr: .ascii "\nFind max & min\n\n"
newLine: .asciiz "\n"
a1Msg: .asciiz "min = "
a2Msg: .asciiz "max = "

.text
.globl main
.ent main
main:
la $a0, hdr
li $v0, 4
syscall

la $t0 array # address of the first element of array. Basically a pointer to the first element of the array.
lw $t1, len #15
lw $s2, ($t0) # min
lw $s3, ($t0) # max
loop:
    lw $t4, ($t0)
	bge $t4, $s2, NotMin
	move $s2, $t4
	NotMin:
		ble $t4, $s3, NotMax
		move $s3, $t4
	NotMax:
		sub $t1, $t1, 1 # length of array gets decremented
		addi $t0, $t0, 4 # increment the address of the pointer by 4 byte
		bgez $t1, loop # if len >= 0 loop

la $a0, a1Msg
li $v0, 4
syscall

move $a0, $s2
li $v0, 1
syscall

la $a0, newLine
li $v0, 4
syscall

la $a0, a2Msg
li $v0, 4
syscall

move $a0, $s3
li $v0, 1
syscall

li $v0, 10
syscall
.end main
