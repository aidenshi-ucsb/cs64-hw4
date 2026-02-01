# maximum.asm program
# CS 64, Z.Matni
#
# Get 3 integer inputs from the user (std.in)
# Reveal the maximum absolute value (e.g., entering -3, 2, 1 will give the answer 3)
# See assignment description for details

#Data Area (i.e. memory setup directive)
.data
	# TODO: Complete these incomplete declarations / initializations

enter_prompt:	 .asciiz "Enter the next number:\n"
maximum:	 .asciiz "Maximum: "
newline:	 .asciiz "\n"

#Text Area (i.e. instructions/code directive)
.text

main:
	# num remaining counter
	li $t0, 3
	# max counter, storing -1 since abs value ensures it will be greater than this
	li $t1, -1
prompt:
	li $v0, 4
	la $a0, enter_prompt
	syscall
	li $v0, 5
	syscall
	srl $t2, $v0, 31
	beq $t2, $zero compare
negate:	
	nor $v0, $v0, $zero 
	addi $v0, $v0, 1
compare:	
	blt $v0, $t1, loop_if_needed
	move $t1, $v0
loop_if_needed:	
	addi $t0, $t0, -1
	bne $t0, $zero, prompt

	# print last line
	li $v0, 4
	la $a0, maximum
	syscall

	li $v0, 1
	move $a0, $t1
	syscall

	li $v0 4
	la $a0 newline
	syscall
	
exit:
	li $v0, 10
	syscall
