        .data
prompt:      .asciiz "Enter element: "
result_msg:  .asciiz "The sum of the array elements is: "
A:           .word 0, 0, 0, 0, 0        # properly aligned space for 5 integers

        .text
        .globl main

main:
        la $t0, A
        li $t1, 5
        li $t2, 0

input_loop:
        beq $t2, $t1, sum_start
        li $v0, 4
        la $a0, prompt
        syscall
        li $v0, 5
        syscall
        move $t3, $v0
        sll $t4, $t2, 2
        add $t5, $t0, $t4
        sw $t3, 0($t5)
        addi $t2, $t2, 1
        j input_loop

sum_start:
        li $t6, 0
        li $t2, 0

sum_loop:
        beq $t2, $t1, print_result
        sll $t4, $t2, 2
        add $t5, $t0, $t4
        lw $t7, 0($t5)
        add $t6, $t6, $t7
        addi $t2, $t2, 1
        j sum_loop

print_result:
        li $v0, 4
        la $a0, result_msg
        syscall
        move $a0, $t6
        li $v0, 1
        syscall
        li $v0, 10
        syscall
