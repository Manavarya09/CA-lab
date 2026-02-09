        .data
A:  .word 12, 45, 23, 67, 89, 34, 76, 11, 90, 54   # array with 10 elements
n:  .word 10
msg: .asciiz "Largest element in the array is: "

        .text
        .globl main

main:
        la $t0, A          # $t0 = base address of array A
        lw $t1, n          # $t1 = size of array (10)
        
        lw $t2, 0($t0)     # $t2 = current max = A[0]
        addi $t3, $zero, 1 # $t3 = index = 1

loop:
        beq $t3, $t1, done # if index == n, exit loop

        sll $t4, $t3, 2    # offset = index * 4 (word = 4 bytes)
        add $t5, $t0, $t4  # $t5 = address of A[index]
        lw $t6, 0($t5)     # $t6 = A[index]

        # Compare A[index] with current max
        ble $t6, $t2, skip # if A[index] <= max, skip update
        move $t2, $t6      # else update max = A[index]

skip:
        addi $t3, $t3, 1   # index++
        j loop

done:
        # Print message
        li $v0, 4
        la $a0, msg
        syscall

        # Print largest element
        move $a0, $t2
        li $v0, 1
        syscall

        # Exit program
        li $v0, 10
        syscall
