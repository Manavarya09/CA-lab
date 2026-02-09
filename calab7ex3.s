        .data
msg_n:      .asciiz "Enter the number of terms (max 47): "
msg_term:   .asciiz "Fibonacci series:\n"

        .text
        .globl main

main:
        li $v0, 4
        la $a0, msg_n
        syscall

        li $v0, 5
        syscall
        move $a0, $v0       # n in $a0

        li $v0, 4
        la $a0, msg_term
        syscall

        jal fibo

        li $v0, 10
        syscall


# =====================================
# PROCEDURE: fibo
# Input: $a0 = n (number of terms)
# =====================================
fibo:
        li $t0, 0           # a = 0
        li $t1, 1           # b = 1
        move $t2, $a0       # n
        li $t3, 0           # counter i

        # Print first term (0)
        li $v0, 1
        move $a0, $t0
        syscall
        li $v0, 11
        li $a0, 10
        syscall

        ble $t2, 1, fib_done   # if n <= 1, done

        # Print second term (1)
        li $v0, 1
        move $a0, $t1
        syscall
        li $v0, 11
        li $a0, 10
        syscall

        li $t3, 2               # counter i = 2

fib_loop:
        bge $t3, $t2, fib_done

        addu $t5, $t0, $t1      # c = a + b (unsigned add to avoid overflow exception)

        # Print c
        li $v0, 1
        move $a0, $t5
        syscall
        li $v0, 11
        li $a0, 10
        syscall

        move $t0, $t1           # a = b
        move $t1, $t5           # b = c
        addi $t3, $t3, 1
        j fib_loop

fib_done:
        jr $ra
