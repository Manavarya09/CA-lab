.data
prompt:   .asciiz "Enter a number: "
evenMsg:  .asciiz "Even\n"
oddMsg:   .asciiz "Odd\n"

.text
.globl main

main:
        # Ask user for number
        li $v0, 4
        la $a0, prompt
        syscall

        # Read number
        li $v0, 5
        syscall
        move $t0, $v0      # number in $t0

        # Divide number by 2
        li $t1, 2
        div $t0, $t1
        mfhi $t2           # remainder in $t2

        # If remainder != 0 → Odd
        bne $t2, $zero, ODD

        # Print Even
        li $v0, 4
        la $a0, evenMsg
        syscall
        j EXIT

ODD:
        # Print Odd
        li $v0, 4
        la $a0, oddMsg
        syscall

EXIT:
        li $v0, 10
	syscall
