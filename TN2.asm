.data
.text
main: 
	li $a0, 25521403
	li $a1, 25521403
	jal multu_sw
	move $a1,$v0
	move $a0, $v1
	print_pair:
        move  $t9, $a1
        li    $v0, 34               
        syscall
        li    $a0, 32               
        li    $v0, 11
        syscall
        move  $a0, $t9
        li    $v0, 34
        syscall
        li    $a0, 10               
        li    $v0, 11
        syscall
	li $v0,10
	syscall 
multu_sw:
    addu  $v1, $zero, $zero   
    addu  $v0, $zero, $zero         
    addu $t0, $a0, $zero
    addu $t1, $zero, $zero
    addu $t2, $a1, $zero

multu_loop:
    addu  $t4, $zero, $zero  
    andi  $t5, $t2, 1     
    beq   $t5, $zero, multu_shift
    addu  $v0, $v0, $t0     
    sltu  $t4, $v0, $t0
    addu $v1, $v1, $t1
    addu $v1, $v1, $t4		    

multu_shift:
    beq   $t2, $zero, multu_loop
    srl   $t6, $t0, 31  
    sll   $t1, $t1, 1  
    or    $t1, $t1, $t6      
    sll   $t0, $t0, 1
    srl   $t2, $t2, 1                
    jr    $ra                  
