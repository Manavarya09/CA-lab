        .data
msgA:   .asciiz "Enter base (a): "
msgN:   .asciiz "Enter power (n): "
msgR:   .asciiz "Result = "

        .text
        .globl main

main:
        li $v0,4
        la $a0,msgA
        syscall

        li $v0,5
        syscall
        move $a0,$v0

        li $v0,4
        la $a0,msgN
        syscall

        li $v0,5
        syscall
        move $a1,$v0

        jal power

        move $t0,$v0

        li $v0,4
        la $a0,msgR
        syscall

        li $v0,1
        move $a0,$t0
        syscall

        li $v0,10
        syscall

power:
        beq $a1,1,base_case
        addi $sp,$sp,-8
        sw $ra,0($sp)
        sw $a0,4($sp)
        addi $a1,$a1,-1
        jal power
        lw $t1,4($sp)
        mul $v0,$v0,$t1
        lw $ra,0($sp)
        addi $sp,$sp,8
        jr $ra

base_case:
        move $v0,$a0
        jr $ra
