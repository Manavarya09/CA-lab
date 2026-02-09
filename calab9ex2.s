.data
    msg1: .asciiz "Enter temperature in Fahrenheit: "
    msg2: .asciiz "Temperature in Celsius: "

.text
.globl main
main:
    # Ask user for Fahrenheit input
    li $v0, 4
    la $a0, msg1
    syscall

    # Read Fahrenheit as float
    li $v0, 6          # syscall 6 = read float
    syscall
    mov.s $f12, $f0    # $f12 = Fahrenheit value (F)

    # Compute (F - 32)
    li.s $f1, 32.0
    sub.s $f2, $f12, $f1   # $f2 = F - 32

    # Compute (5 / 9)
    li.s $f3, 5.0
    li.s $f4, 9.0
    div.s $f5, $f3, $f4    # $f5 = 5 / 9

    # Multiply (5/9) * (F - 32)
    mul.s $f0, $f5, $f2    # $f0 = Celsius value (C)

    # Print result
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 2          # syscall 2 = print float
    mov.s $f12, $f0
    syscall

    # Exit
    li $v0,10
    syscall
