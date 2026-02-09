        .data
msg1:   .asciiz "Enter first number: "
msg2:   .asciiz "Enter second number: "
msg_sum: .asciiz "\nSum = "
msg_diff:.asciiz "\nDifference = "
msg_prod:.asciiz "\nProduct = "
msg_quot:.asciiz "\nQuotient = "

        .text
        .globl main

main:
        # --- Read first number ---
        li $v0, 4
        la $a0, msg1
        syscall

        li $v0, 5
        syscall
        move $t0, $v0        # store first number (x)

        # --- Read second number ---
        li $v0, 4
        la $a0, msg2
        syscall

        li $v0, 5
        syscall
        move $t1, $v0        # store second number (y)

        # ========== SUM ==========
        move $a0, $t0
        move $a1, $t1
        jal sum
        move $s0, $v0        # save result

        li $v0, 4
        la $a0, msg_sum
        syscall

        li $v0, 1
        move $a0, $s0
        syscall

        # ========== DIFFERENCE ==========
        move $a0, $t0
        move $a1, $t1
        jal difference
        move $s1, $v0

        li $v0, 4
        la $a0, msg_diff
        syscall

        li $v0, 1
        move $a0, $s1
        syscall

        # ========== PRODUCT ==========
        move $a0, $t0
        move $a1, $t1
        jal product
        move $s2, $v0

        li $v0, 4
        la $a0, msg_prod
        syscall

        li $v0, 1
        move $a0, $s2
        syscall

        # ========== QUOTIENT ==========
        move $a0, $t0
        move $a1, $t1
        jal quotient
        move $s3, $v0

        li $v0, 4
        la $a0, msg_quot
        syscall

        li $v0, 1
        move $a0, $s3
        syscall

        # --- Exit program ---
        li $v0, 10
        syscall


# =====================================
# PROCEDURES
# =====================================

sum:
        add $v0, $a0, $a1     # v0 = x + y
        jr $ra

difference:
        sub $v0, $a0, $a1     # v0 = x - y
        jr $ra

product:
        mul $v0, $a0, $a1     # v0 = x * y
        jr $ra

quotient:
        beqz $a1, div_error   # check divide by zero
        div $a0, $a1
        mflo $v0              # quotient = LO
        jr $ra

div_error:
        li $v0, 4
        la $a0, msg_quot
        syscall
        li $v0, 4
        la $a0, error_msg
        syscall
        move $v0, $zero
        jr $ra
