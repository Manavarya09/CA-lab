        .data
str:        .asciiz "Hello World!"
rev:        .space 50                     # space to store reversed string
msg:        .asciiz "The reversed string is: "

        .text
        .globl main

main:
        la $t0, str                       # $t0 → address of original string
        la $t1, rev                       # $t1 → address to store reversed string

# Step 1: Find string length
        li $t2, 0                         # $t2 = length counter

len_loop:
        lb $t3, 0($t0)                    # load character
        beqz $t3, reverse_start           # stop if null terminator
        addi $t2, $t2, 1                  # increment length
        addi $t0, $t0, 1                  # move to next character
        j len_loop

# Step 2: Reverse the string
reverse_start:
        la $t0, str                       # reload base address of string
        add $t4, $t0, $t2                 # $t4 = str + length
        addi $t4, $t4, -1                 # point to last character (not '\0')
        li $t5, 0                         # index counter for reversed string

rev_loop:
        bltz $t2, print_result            # if length < 0, end
        lb $t6, 0($t4)                    # load character from end
        sb $t6, 0($t1)                    # store into reversed string
        addi $t4, $t4, -1                 # move backward in original string
        addi $t1, $t1, 1                  # move forward in reversed string
        addi $t2, $t2, -1                 # decrement remaining count
        bgez $t2, rev_loop

# Step 3: Add null terminator at end of reversed string
        sb $zero, 0($t1)

# Step 4: Display the reversed string
print_result:
        li $v0, 4
        la $a0, msg
        syscall

        li $v0, 4
        la $a0, rev
        syscall

# Exit program
        li $v0, 10
        syscall
