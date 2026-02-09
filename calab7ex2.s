        .data
array:      .word 10, 25, 37, 42, 55, 63, 78, 81, 90, 99
msg1:       .asciiz "Enter element to search: "
found_msg:  .asciiz "Element found at index: "
notfound_msg:.asciiz "Element not found.\n"

        .text
        .globl main

main:
        # --- Prepare array base address and size ---
        la $a0, array         # base address of array
        li $a1, 10            # total number of elements

        # --- Take input for search element ---
        li $v0, 4
        la $a0, msg1
        syscall

        li $v0, 5
        syscall
        move $a2, $v0         # search element in $a2

        # --- Call linear search procedure ---
        jal linear_search

        # --- Check result ---
        beqz $v0, not_found   # if $v0 == 0 → not found

        # --- If found ---
        li $v0, 4
        la $a0, found_msg
        syscall

        li $v0, 1
        move $a0, $v1         # print index
        syscall
        j exit

not_found:
        li $v0, 4
        la $a0, notfound_msg
        syscall

exit:
        li $v0, 10
        syscall


# ===========================================
# PROCEDURE: linear_search
# Input : $a0 = base address of array
#         $a1 = number of elements
#         $a2 = search element
# Output: $v0 = 1 if found, 0 if not found
#         $v1 = index if found, -1 if not found
# ===========================================

linear_search:
        li $t0, 0              # index = 0
        li $v0, 0              # assume not found
        li $v1, -1             # default index = -1

search_loop:
        beq $t0, $a1, end_search   # if index == n → end
        lw $t1, 0($a0)             # load current element
        beq $t1, $a2, found        # if equal → found

        addi $a0, $a0, 4           # move to next element
        addi $t0, $t0, 1           # index++
        j search_loop

found:
        li $v0, 1                  # found flag = 1
        move $v1, $t0              # store index

end_search:
        jr $ra
