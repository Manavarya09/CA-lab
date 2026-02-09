.data
prompt:  .asciiz "Enter a number: "
result:  .asciiz "The sum of digits is: "

        .text
        .globl main
main:
        # Ask for number
        li $v0, 4
        la $a0, prompt
        syscall

        # Read integer N
        li $v0, 5
        syscall
        move $t0, $v0        # N in $t0

        # Initialize sum = 0
        li $t1, 0            # sum in $t1

loop:
        beq $t0, $zero, done   # while (N != 0)

        # remainder = N % 10
        li $t2, 10
        div $t0, $t2
        mfhi $t3              # remainder in $t3

        # sum = sum + remainder
        add $t1, $t1, $t3

        # N = N / 10
        mflo $t0              # quotient in $t0

        j loop

done:
        # Print result label
        li $v0, 4
        la $a0, result
        syscall

        # Print sum
        li $v0, 1
        move $a0, $t1
        syscall

        # Exit
        li $v0, 10
	syscall
