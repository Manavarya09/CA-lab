.data
a1:  .word 6
b1:  .word 41
c1:  .word 3
d1:  .word 5
e1:  .word 2
msg: .asciiz "Result of expression a = a*b/c%d+e is: "

        .text
        .globl main
main:
        # Load variables into registers
        lw $t0, a1          
        lw $t1, b1
        lw $t2, c1
        lw $t3, d1
        lw $t4, e1

        # Step 1: t5 = a * b
        mul $t5, $t0, $t1

        # Step 2: t6 = t5 / c
        div $t5, $t2
        mflo $t6    

        # Step 3: t7 = t6 % d
        div $t6, $t3
        mfhi $t7    

        # Step 4: a = t7 + e
        add $t0, $t7, $t4

        # Store result back into memory
        sw $t0, a1

        # Print message
        li $v0, 4
        la $a0, msg
        syscall

        # Print result
        li $v0, 1
        move $a0, $t0
        syscall

        # Exit
        li $v0, 10
	syscall
