# arithmetic.asm program
# CS 64, Z.Matni
#
# 1. Prompt the user for 3 inputs: a, b, c
# 2. Calculate 8*( a - 5*b) + 64*c using only one mult instruction
# 3. Print out the result

.text
main:
	li $v0, 5
	syscall
	move $t0, $v0

	li $v0, 5
	syscall
	move $t1, $v0

	li $v0, 5
	syscall
	move $t2, $v0

	li $t3, 5
	mult $t1, $t3
	mflo $t1
	sub $t0, $t0, $t1
	sll $t0, $t0, 3

	sll $t2, $t2, 6
	add $a0, $t0, $t2
	li $v0, 1
	syscall
exit:
	li $v0, 10
	syscall
