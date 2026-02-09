        .data
str1:       .asciiz "Hello "
str2:       .asciiz "World!"
result:     .space 100
msg:        .asciiz "The concatenated string is: "

        .text
        .globl main

main:
        la $t0, str1          # $t0 -> address of str1
        la $t1, str2          # $t1 -> address of str2
        la $t2, result        # $t2 -> address where result is stored

# Step 1: Copy first string (str1 → result)
copy_str1:
        lb $t3, 0($t0)        # load one byte from str1
        beqz $t3, copy_str2   # if null terminator, move to str2
        sb $t3, 0($t2)        # store into result
        addi $t0, $t0, 1      # move to next char in str1
        addi $t2, $t2, 1      # move to next position in result
        j copy_str1

# Step 2: Copy second string (str2 → result)
copy_str2:
        lb $t3, 0($t1)        # load one byte from str2
        beqz $t3, done        # if null terminator, stop
        sb $t3, 0($t2)        # store into result
        addi $t1, $t1, 1      # move to next char in str2
        addi $t2, $t2, 1      # move to next position in result
        j copy_str2

# Step 3: Add null terminator at end
done:
        sb $zero, 0($t2)      # end result with '\0'

# Step 4: Print message and result
        li $v0, 4
        la $a0, msg
        syscall

        li $v0, 4
        la $a0, result
        syscall

# Exit program
        li $v0, 10
        syscall
