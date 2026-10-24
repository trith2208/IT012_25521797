# Bien       Thanh ghi
# reading0   $s0   dau thang 1
# reading1   $s1   dau thang 2
# reading2   $s2   dau thang 3
# reading3   $s3   cuoi thang 3
# usage1     $t0   dien nang thang 1
# usage2     $t1   dien nang thang 2
# usage3     $t2   dien nang thang 3
# total      $t3   usage1 + usage2 + usage3

.data
prompt: .asciiz "Nhap chi so (kWh): "
m1:     .asciiz "Thang 1: "
m2:     .asciiz "Thang 2: "
m3:     .asciiz "Thang 3: "
tot:    .asciiz "Tong:    "
nl:     .asciiz "\n"

.text
.globl main
main:
     # ??C 4 CH? S? CÔNG T? (Reading0 - reading1
     
     # -- ??c reading0 l?u vào $s0 ---
     li $v0, 4
     la $a0, prompt
     syscall
     li $v0, 5
     syscall
     add $s0, $v0, $zero
     
     #-- ??c reading1 l?u vào $s1
     li $v0, 4
     la $a0, prompt
     syscall
     li $v0, 5
     syscall
     add $s1, $v0, $zero
     
     #-- ??c reading2 l?u vào $s2
     li $v0, 4
     la $a0, prompt
     syscall
     li $v0, 5
     syscall
     add $s2, $v0, $zero
     
     #-- ??c reading3 l?u vào $s3
     li $v0, 4
     la $a0, prompt
     syscall
     li $v0, 5
     syscall
     add $s3, $v0, $zero
     
     #TH?C HI?N TÍNH TOÁN 
     
     # >>> usage1 = reading1 - reading0
     sub $t0, $s1, $s0
     # >>> usage2 = reading2 - reading1
     sub $t1, $s2, $s1
     # >>> usage3 = reading3 - reading2
     sub $t2, $s3, $s2
     # >>> total = usage1 + usage2 + usage3   (hai lenh add)
     add $t3, $t0, $t1
     add $t3, $t3, $t2
     
     # IN K?T QU? TÍNH TOÁN
     
     #-- In "Thang 1: usage1" --
     li $v0, 4	# In chuoi "Thang 1: "
     la $a0, m1
     syscall
     li $v0, 1	# Dich vu 1: in so nguyen usage1 ($t0)
     add $a0, $t0, $zero
     syscall
     li $v0, 4	# In xuong dong "\n"
     la $a0, nl
     syscall
     
     #-- In "Thang 2: usage2" --
     li $v0, 4	# In chuoi "Thang 2: "
     la $a0, m2
     syscall
     li $v0, 1	# Dich vu 1: in so nguyen usage2 ($t1)
     add $a0, $t1, $zero
     syscall
     li $v0, 4	# In xuong dong "\n"
     la $a0, nl
     syscall
     
     #-- In "Thang 3: usage3" --
     li $v0, 4	# In chuoi "Thang 3: "
     la $a0, m3
     syscall
     li $v0, 1	# Dich vu 1: in so nguyen usage3 ($t2)
     add $a0, $t2, $zero
     syscall
     li $v0, 4	# In xuong dong "\n"
     la $a0, nl
     syscall
     
     #-- In "Total: total" --
     li $v0, 4	# In chuoi "Thang 4: "
     la $a0, tot
     syscall
     li $v0, 1	# Dich vu 1: in so nguyen total ($t3)
     add $a0, $t3, $zero
     syscall
     li $v0, 4	# In xuong dong "\n"
     la $a0, nl
     syscall
     
     # K?T THÚC CH??NG TRÌNH
     li $v0, 10
     syscall
    
    
     
     
     
     
     
     
     