        .data
msgN:   .asciiz "Enter n: "
msgS:   .asciiz "Sum = "

        .text
        .globl main

main:
        li $v0,4
        la $a0,msgN
        syscall

        li $v0,5
        syscall
        move $a0,$v0

        jal RSum
        move $t0,$v0

        li $v0,4
        la $a0,msgS
        syscall

        li $v0,1
        move $a0,$t0
        syscall

        li $v0,10
        syscall


RSum:
        beq $a0,1,return_one

        addi $sp,$sp,-8
        sw $ra,0($sp)
        sw $a0,4($sp)

        addi $a0,$a0,-1
        jal RSum

        lw $t1,4($sp)
        add $v0,$v0,$t1

        lw $ra,0($sp)
        addi $sp,$sp,8
        jr $ra

return_one:
        li $v0,1
        jr $ra
