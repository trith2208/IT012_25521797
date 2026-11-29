# 25521797 - Nguyen Tri Thong
# Ma nguon 8 - dien nang tung thang
# Thanh ghi them:
#   $t0: do doi 4 * i
#   $t1: dia chi reading[i]
#   $t2: dia chi usage[i]
#   $t6: ket qua so sanh tim max
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48

.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 12   # n = 12 thang
  addi $s4, $zero, 0    # tong dien nang
  addi $s5, $zero, 0    # dien nang lon nhat
  addi $s6, $zero, 0    # thang cao nhat

Loop:
  # >>> thoat neu i == n
  beq  $s2, $s3, Done
  # >>> tinh dia chi reading[i]
  sll  $t0, $s2, 2
  # >>> $t3 = reading[i], $t4 = reading[i+1]
  add  $t1, $t0, $s0
  lw   $t3, 0($t1)
  lw   $t4, 4($t1)
  # >>> $t5 = $t4 - $t3 (dien nang thang i+1)
  sub  $t5, $t4, $t3
  # >>> tinh dia chi usage[i], luu $t5 vao usage[i]
  add  $t2, $t0, $s1
  sw   $t5, 0($t2)

  # >>> cong don tong va tim thang cao nhat
  add  $s4, $s4, $t5
  slt  $t6, $s5, $t5
  beq  $t6, $zero, SkipMax
  move $s5, $t5
  addi $s6, $s2, 1
SkipMax:

  # >>> in "Thang ", i+1, ": ", $t5, xuong dong
  li   $v0, 4
  la   $a0, m1
  syscall

  li   $v0, 1
  addi $a0, $s2, 1
  syscall

  li   $v0, 4
  la   $a0, m2
  syscall

  li   $v0, 1
  move $a0, $t5
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  # >>> i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j    Loop

Done:
  # >>> in tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall

  li   $v0, 1
  move $a0, $s4
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  # >>> in thang cao nhat
  li   $v0, 4
  la   $a0, mm
  syscall

  li   $v0, 1
  move $a0, $s6
  syscall

  li   $v0, 4
  la   $a0, lp
  syscall

  li   $v0, 1
  move $a0, $s5
  syscall

  li   $v0, 4
  la   $a0, rp
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall
