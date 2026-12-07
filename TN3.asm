.data
.text
main: 
	li $a0, 12345
	li $a1, 0
	jal divu_sw
	move $a1,$v1
	move $a0, $v0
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
        divu $t1, $a0,$a1
	li $v0,10
	syscall 
divu_sw:
    bne   $a1, $zero, divu_init
    addiu $v0, $zero, -1        
    addu  $v1, $a0, $zero      
    jr    $ra

divu_init:
    addu  $v0, $zero, $zero     
    addu  $t0, $zero, $zero     
    addu  $v1, $a0, $zero     
    addu  $t1, $a1, $zero      
    addu  $t2, $zero, $zero     
    addiu $t3, $zero, 33    

divu_loop:
    sltu  $t4, $t0, $t1        
    bne   $t4, $zero, divu_no_sub
    bne   $t0, $t1, divu_sub
    sltu  $t4, $v1, $t2     
    bne   $t4, $zero, divu_no_sub

divu_sub:
    sltu  $t4, $v1, $t2 
    subu  $v1, $v1, $t2 
    subu  $t0, $t0, $t1 
    subu  $t0, $t0, $t4
    sll   $v0, $v0, 1  
    ori   $v0, $v0, 1    
    j     divu_shift
divu_no_sub:
    sll   $v0, $v0, 1        
divu_shift:
    srl   $t2, $t2, 1         
    sll   $t5, $t1, 31      
    or    $t2, $t2, $t5      
    srl   $t1, $t1, 1       
    addiu $t3, $t3, -1          
    bne   $t3, $zero, divu_loop
    jr    $ra