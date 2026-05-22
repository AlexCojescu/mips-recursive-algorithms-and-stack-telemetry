.data
prompt: .asciiz "Please enter a number: "

.text
main:
    addi $sp, $sp, -4   #reserve space in main stack frame

    li $v0, 4     #print prompt
    la $a0, prompt
    syscall

    li $v0, 5 
    syscall
    move $a0, $v0   #rgument x for recursion(x)

    jal recursion    #call recursion

    move $a0, $v0     #print returned value
    li $v0, 1
    syscall

    li $a0, 10    #print newline
    li $v0, 11
    syscall

    addi $sp, $sp, 4       
    li $v0, 10    #exit
    syscall


recursion:
    addi $sp, $sp, -16 
    sw $ra, 0($sp) # save return address
    sw $a0, 4($sp)       #save original m

    addi $t0, $a0, 1    #if (m == -1)
    beq $t0, $zero, ret_three

    slti $t0, $a0, -1    #if (m < -1)
    beq $t0, $zero, recurse_case

    addi $t1, $a0, 2    #if (m == -2)
    beq $t1, $zero, ret_one

    li $v0, 2        #m < -2
    j end_recur

ret_three:
    li $v0, 3
    j end_recur

ret_one:
    li $v0, 1
    j end_recur

recurse_case:
    lw $a0, 4($sp)    #recursion(m - 3)
    addi $a0, $a0, -3
    jal recursion
    sw $v0, 8($sp)   #save recursion(m - 3)

    lw $t0, 4($sp) #load original m
    lw $t1, 8($sp)  #load recursion(m - 3)
    add $t1, $t1, $t0  #recursion(m - 3) + m
    sw $t1, 12($sp)   

    lw $a0, 4($sp)  #recursion(m - 2)
    addi $a0, $a0, -2
    jal recursion

    lw $t1, 12($sp)     #load partial result
    add $v0, $t1, $v0

end_recur:
    lw $ra, 0($sp)     #restore return address
    addi $sp, $sp, 16 
    jr $ra