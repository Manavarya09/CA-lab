.data
    base:       .word 0
    exponent:   .word 0
    result:     .word 0
    msg1:       .asciiz "Enter base: "
    msg2:       .asciiz "Enter exponent: "
    msg3:       .asciiz "Result = "

.text
.globl main

main:
    # Ask for base
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    move $t0, $v0        # base

    # Ask for exponent
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    move $t1, $v0        # exponent

    # Call power(base, exponent)
    move $a0, $t0        # base → a0
    move $a1, $t1        # exponent → a1
    jal power

    move $t2, $v0        # result in v0 → t2

    # Print result
    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    # Exit
    li $v0, 10
    syscall


# Recursive procedure: power(base, exponent)
power:
    addi $sp, $sp, -8     # make space for ra and exponent
    sw $ra, 4($sp)
    sw $a1, 0($sp)

    beq $a1, $zero, base_case  # if exponent == 0 → return 1

    addi $a1, $a1, -1          # exponent - 1
    jal power                  # recursive call

    lw $a1, 0($sp)             # restore exponent
    lw $ra, 4($sp)
    addi $sp,$sp,8
    mul $v0, $a0, $v0          # base * power(base, exponent-1)
    jr $ra

base_case:
    li $v0, 1                  # return 1
    lw $ra, 4($sp)
    addi $sp,$sp,8
    jr $ra
