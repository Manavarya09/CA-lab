.data
A: .word 4, 8, 12, 16, 20
len: .word 5
msg1: .asciiz "Element not found"
msg2: .asciiz "Element found at : "
msg3: .asciiz "Enter a num to find"
.text

main:
la $t0,A
lw $t1,len

li $v0,4
la $a0,msg3
syscall

li $v0,5
syscall
move $t2,$v0
li $t3,0

loop:
beq $t3,$t1,not_found
lw $t5,0($t0)
beq $t5,$t2,found
addi $t0,$t0,4
addi $t3,$t3,1
j loop

found:
li $v0,4
la $a0,msg2
syscall
li $v0,1
move $a0,$t3
syscall
j end

not_found:
li $v0,4
la $a0,msg1
syscall

end:
li $v0,10
syscall
