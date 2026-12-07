.data
A: .word 0x7FFFFFFF,0xFFFFFFFF,0x80000000,0x00000001,0x40000000
B: .word 0x00000001,0x00000001,0x80000000,0x00000002,0x3FFFFFFF
.text
add_flags:
    addu $v0, $a0, $a1     
    sltu $v1, $v0, $a0     
    xor  $t0, $v0, $a0     
    xor  $t1, $v0, $a1     
    and  $t0, $t0, $t1      
    srl  $t0, $t0, 31      
    sll  $t0, $t0, 1        
    or   $v1, $v1, $t0      
    jr   $ra                
