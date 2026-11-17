.data
arrayA:.word 1, 2, 3, 4, 5, 6
arrayB:.word 2, 4, 5, 7, 8
lenA: .word 6
lenB: .word 5
c: .asciiz ","
a: .asciiz "B - A = "
.globl main
.ent main
.text

main:
la $s0,arrayA
la $t1,arrayB
lw $s2, lenA
lw $t2,lenB
li $v0,4
la $a0,a
syscall

loop2:
lw $t5,0($t1)
la $s0,arrayA
lw $s2, lenA
	loop3:
	lw $t4,0($s0)
	beq $t5, $t4, zapis

	sub $s2, $s2, 1
	add $s0, $s0, 4
	beqz $s2, next
	j loop3
	
	zapis: 	
	move $a0, $t5
	li $v0,1
	syscall
	li $v0,4
	la $a0,c
	syscall
	next:
	sub $t2,$t2,1
	add $t1,$t1,4
	beqz $t2,exit
	j loop2

exit:
li $v0,10
syscall
.end main
