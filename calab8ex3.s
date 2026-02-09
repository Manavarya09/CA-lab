.data
    arr:    .word 2, 4, 6, 8, 10, 12, 14, 16
    n:      .word 8
    key:    .word 10

    msg1:   .asciiz "Element found at index: "
    msg2:   .asciiz "Element not found\n"

.text
.globl main

main:
    la  $a0, arr         # address of array
    li  $a1, 0           # left index = 0
    lw  $t0, n
    addi $a2, $t0, -1    # right index = n - 1
    lw  $a3, key         # search element (key)

    jal binary_search    # call procedure

    move $t1, $v0        # return value in t1

    # If return value == -1, not found
    li $t2, -1
    beq $t1, $t2, not_found

    # Print "Element found at index:"
    li $v0, 4
    la $a0, msg1
    syscall

    # Print index
    li $v0, 1
    move $a0, $t1
    syscall

    j end_prog

not_found:
    li $v0, 4
    la $a0, msg2
    syscall

end_prog:
    li $v0, 10
    syscall

# ---------------------------------------------------
# Procedure: binary_search(array, left, right, key)
# Returns index if found, -1 otherwise
# ---------------------------------------------------
binary_search:
    addi $sp, $sp, -20
    sw $ra, 16($sp)
    sw $a0, 12($sp)
    sw $a1, 8($sp)
    sw $a2, 4($sp)
    sw $a3, 0($sp)

    bgt $a1, $a2, not_found_case  # if left > right, return -1

    add $t0, $a1, $a2
    sra $t0, $t0, 1       # mid = (left + right) / 2

    sll $t1, $t0, 2       # mid * 4 (word size)
    add $t1, $a0, $t1
    lw  $t2, 0($t1)       # arr[mid]

    beq $t2, $a3, found_case
    blt $t2, $a3, right_half

# --- Left half recursive call ---
left_half:
    move $a2, $t0         # right = mid - 1
    addi $a2, $a2, -1
    jal binary_search
    j return_bs

# --- Right half recursive call ---
right_half:
    move $a1, $t0         # left = mid + 1
    addi $a1, $a1, 1
    jal binary_search
    j return_bs

found_case:
    move $v0, $t0         # return index
    j clean_exit

not_found_case:
    li $v0, -1            # return -1
    j clean_exit

return_bs:
    # recursive return value already in $v0
    j clean_exit

clean_exit:
    lw $a3, 0($sp)
    lw $a2, 4($sp)
    lw $a1, 8($sp)
    lw $a0, 12($sp)
    lw $ra, 16($sp)
    addi $sp,$sp,20
    jr $ra
