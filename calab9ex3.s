.data
    msg_a: .asciiz "Enter coefficient a: "
    msg_b: .asciiz "Enter coefficient b: "
    msg_c: .asciiz "Enter coefficient c: "
    msg_x: .asciiz "Enter value of x: "
    msg_result: .asciiz "The value of ax^2 + bx + c is: "

.text
.globl main
main:
    # ----- Read a -----
    li $v0, 4
    la $a0, msg_a
    syscall

    li $v0, 6         # read float
    syscall
    mov.s $f1, $f0    # a -> $f1

    # ----- Read b -----
    li $v0, 4
    la $a0, msg_b
    syscall

    li $v0, 6
    syscall
    mov.s $f2, $f0    # b -> $f2

    # ----- Read c -----
    li $v0, 4
    la $a0, msg_c
    syscall

    li $v0, 6
    syscall
    mov.s $f3, $f0    # c -> $f3

    # ----- Read x -----
    li $v0, 4
    la $a0, msg_x
    syscall

    li $v0, 6
    syscall
    mov.s $f4, $f0    # x -> $f4

    # ----- Compute x^2 -----
    mul.s $f5, $f4, $f4     # f5 = x * x

    # ----- Compute a*x^2 -----
    mul.s $f6, $f1, $f5     # f6 = a * x^2

    # ----- Compute b*x -----
    mul.s $f7, $f2, $f4     # f7 = b * x

    # ----- Compute (ax^2 + bx) -----
    add.s $f8, $f6, $f7     # f8 = ax^2 + bx

    # ----- Compute (ax^2 + bx + c) -----
    add.s $f9, $f8, $f3     # f9 = ax^2 + bx + c

    # ----- Display result -----
    li $v0, 4
    la $a0, msg_result
    syscall

    li $v0, 2              # print float
    mov.s $f12, $f9
    syscall

    # ----- Exit -----
    li $v0,10
    syscall
