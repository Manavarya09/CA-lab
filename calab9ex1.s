.data
    msg1: .asciiz "Enter radius: "
    msg2: .asciiz "Area of circle = "
    pi:   .float 3.1415926535897924

.text
.globl main
main:
    # Prompt user to enter radius
    li $v0, 4
    la $a0, msg1
    syscall

    # Read radius (float input)
    li $v0, 6         # syscall for reading float
    syscall
    mov.s $f12, $f0   # store radius in $f12

    # Load constant pi
    l.s $f1, pi

    # Compute area = pi * r * r
    mul.s $f2, $f12, $f12   # r * r
    mul.s $f0, $f1, $f2     # pi * (r * r) → result in $f0

    # Print "Area of circle = "
    li $v0, 4
    la $a0, msg2
    syscall

    # Print result (float)
    li $v0, 2         # syscall for printing float
    mov.s $f12, $f0
    syscall

    # Exit program
    li $v0,10
    syscall
