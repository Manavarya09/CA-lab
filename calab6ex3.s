        .data
str:        .asciiz "madam"                   # test string
msg_yes:    .asciiz "The string is a palindrome.\n"
msg_no:     .asciiz "The string is not a palindrome.\n"

        .text
        .globl main

main:
        la $t0, str            # $t0 = address of first character
        li $t1, 0              # $t1 = length counter

# Step 1: Find string length
len_loop:
        lb $t2, 0($t0)         # load byte (character)
        beqz $t2, check_start  # if '\0', end of string
        addi $t1, $t1, 1       # increment length
        addi $t0, $t0, 1       # move to next character
        j len_loop

# Step 2: Initialize pointers
check_start:
        la $t3, str            # $t3 = start pointer
        add $t4, $t3, $t1      # $t4 = str + length
        addi $t4, $t4, -1      # $t4 points to last character
        li $t5, 0              # flag = 0 (assume palindrome)

# Step 3: Compare characters
compare_loop:
        bge $t3, $t4, done     # if pointers cross, done
        lb $t6, 0($t3)         # load char from start
        lb $t7, 0($t4)         # load char from end
        bne $t6, $t7, not_pal  # if mismatch, not palindrome
        addi $t3, $t3, 1       # move start forward
        addi $t4, $t4, -1      # move end backward
        j compare_loop

# Step 4: If loop finishes, it's a palindrome
done:
        li $v0, 4
        la $a0, msg_yes
        syscall
        j exit

# Step 5: Not a palindrome
not_pal:
        li $v0, 4
        la $a0, msg_no
        syscall

exit:
        li $v0, 10
        syscall
