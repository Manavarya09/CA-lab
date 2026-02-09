        .data
a1: .word 10     # Example values (you can change or take input)
b1: .word 5
c1: .word 3
d1: .word 4
e1: .word 2

msg: .asciiz "Final value of a1 is: "

        .text
        .globl main

main:
        # Load variables into registers
        lw $t0, a1        # $t0 = a1
        lw $t1, b1        # $t1 = b1
        lw $t2, c1        # $t2 = c1
        lw $t3, d1        # $t3 = d1
        lw $t4, e1        # $t4 = e1

        # Step 1: a1 * b1
        mul $t5, $t0, $t1     # $t5 = a1 * b1

        # Step 2: (a1*b1) / c1
        div $t5, $t2          # divide $t5 by $t2
        mflo $t6              # $t6 = quotient = (a1*b1)/c1

        # Step 3: ((a1*b1)/c1) % d1
        div $t6, $t3          # divide $t6 by d1
        mfhi $t7              # $t7 = remainder = ((a1*b1)/c1) % d1

        # Step 4: (((a1*b1)/c1)%d1) + e1
        add $t8, $t7, $t4     # $t8 = t7 + e1

        # Store result back to a1
        sw $t8, a1

        # -------- Print result --------
        li $v0, 4             # syscall: print string
        la $a0, msg
        syscall

        lw $a0, a1            # load final value of a1
        li $v0, 1             # syscall: print int
        syscall

        # Exit program
        li $v0, 10
        syscall

