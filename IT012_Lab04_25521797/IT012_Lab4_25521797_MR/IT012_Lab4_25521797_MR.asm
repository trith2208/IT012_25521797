# 25521797 - Nguyen Tri Thong
# Ma nguon MR - In so thang thuoc cac bac
# Thanh ghi them:
#   $t6: ket qua so sanh (tim max va phan bac)
#   $t7: bien tam de tang cnt
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
mb:      .asciiz "Bac "
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
usage:   .space 48
cnt:     .word 0, 0, 0, 0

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
  beq  $s2, $s3, Done
  sll  $t1, $s2, 2      # $t1 = 4 * i
  add  $t2, $t1, $s0    # $t2 = dia chi reading[i]
  lw   $t3, 0($t2)      # $t3 = reading[i]
  lw   $t4, 4($t2)      # $t4 = reading[i+1]
  sub  $t5, $t4, $t3    # $t5 = dien nang thang i+1

  add  $t2, $t1, $s1    # $t2 = dia chi usage[i]
  sw   $t5, 0($t2)      # usage[i] = $t5

  # Cong don tong va tim thang cao nhat
  add  $s4, $s4, $t5
  slt  $t6, $s5, $t5
  beq  $t6, $zero, SkipMax
  move $s5, $t5
  addi $s6, $s2, 1
SkipMax:

  # In "Thang ", i+1, ": ", $t5, xuong dong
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

  addi $s2, $s2, 1
  j    Loop

Done:
  # In tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall

  li   $v0, 1
  move $a0, $s4
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  # In thang cao nhat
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

  # Duyet mang usage, dem so thang theo bac gia
  la   $s7, cnt         # $s7 = dia chi nen cnt
  addi $s2, $zero, 0    # i = 0

CountLoop:
  beq  $s2, $s3, PrintCnt
  sll  $t1, $s2, 2
  add  $t2, $t1, $s1
  lw   $t5, 0($t2)      # $t5 = usage[i]

  # Xac dinh bac theo Bang 6
  slti $t6, $t5, 101
  bne  $t6, $zero, Bac1
  slti $t6, $t5, 151
  bne  $t6, $zero, Bac2
  slti $t6, $t5, 201
  bne  $t6, $zero, Bac3
  j    Bac4

Bac1:
  lw   $t7, 0($s7)
  addi $t7, $t7, 1
  sw   $t7, 0($s7)
  j    NextMonth

Bac2:
  lw   $t7, 4($s7)
  addi $t7, $t7, 1
  sw   $t7, 4($s7)
  j    NextMonth

Bac3:
  lw   $t7, 8($s7)
  addi $t7, $t7, 1
  sw   $t7, 8($s7)
  j    NextMonth

Bac4:
  lw   $t7, 12($s7)
  addi $t7, $t7, 1
  sw   $t7, 12($s7)

NextMonth:
  addi $s2, $s2, 1
  j    CountLoop

PrintCnt:
  # In so thang cua 4 bac gia
  addi $s2, $zero, 0    # k = 0
  addi $s3, $zero, 4    # 4 bac

PrintLoop:
  beq  $s2, $s3, Exit
  sll  $t1, $s2, 2
  add  $t2, $t1, $s7
  lw   $t3, 0($t2)      # $t3 = cnt[k]

  li   $v0, 4
  la   $a0, mb
  syscall

  li   $v0, 1
  addi $a0, $s2, 1
  syscall

  li   $v0, 4
  la   $a0, m2
  syscall

  li   $v0, 1
  move $a0, $t3
  syscall

  li   $v0, 4
  la   $a0, nl
  syscall

  addi $s2, $s2, 1
  j    PrintLoop

Exit:
  li   $v0, 10
  syscall