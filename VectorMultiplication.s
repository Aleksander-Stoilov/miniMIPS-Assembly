.data
vectorA: .word 1, 2, 3, 4, 5
vectorB: .word 2, 4, 6, 8, 10
.text
.globl main
.ent main
main:
la $t2, vectorA # $t2 becomes a pointer to the first element of VecA
la $t3, vectorB # $t3 becomes a pointer to the first elemet of VecB
addi $s2, $zero, 0 # This reg is used for the final result, so it has to be zeroed out first.
addi $s3, $zero, 0 # program counter, stops when we multiply all elements
addi $t1, $zero, 1 # internal flag

loop:
	slti $t0, $s3, 5 # if s3 < 5 t0 = 1; We have 5 elements in the arrays, so we want to prevent exceeding them.
	bne $t0, $t1, EXIT # if t0 != t1 stop the program.
	lw $t4, ($t2) # this is int t4 = *t2;
	lw $t5, ($t3)
	mult $t5, $t4 # results gets storred in a LOW reg so we use mflo
	mflo $t6 # intermediate result
	add $s2, $s2, $t6 # We add the intermediate result to our final result
	addi $s3, $s3, 1 # We multipled two elements time, so we increase the program counter.
	addi $t2, $t2, 4 # increment the pointer to vecA by 4 bytes, to get next element
	addi $t3, $t3, 4 # increment the pointer to vecA by 4 bytes, to get next element
j loop
EXIT:
	li $v0, 10
	syscall
	.end main
