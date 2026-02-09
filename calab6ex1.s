        .data
str:        .asciiz "Hello World!"
msg:        .asciiz "The length of the string is: "

        .text
        .globl main

main:
        la $t0, str        # $t0 points to start of string
        li $t1, 0          # $t1 = counter (string length)

loop:
        lb $t2, 0($t0)     # load byte from memory (character)
        beqz $t2, done     # if character == 0 (null terminator), end loop
        addi $t1, $t1, 1   # increment counter
        addi $t0, $t0, 1   # move to next character
        j loop

done:
        li $v0, 4
        la $a0, msg
        syscall

        move $a0, $t1
        li $v0, 1
        syscall

        li $v0, 10
        syscall
