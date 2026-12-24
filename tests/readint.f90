! Integer fields: blanks, signs, limits of each kind, bad text, short records, no final newline.
program readint
  implicit none
  integer(1) :: a
  integer(2) :: b
  integer(4) :: c
  integer(8) :: d
  integer :: i, stat
  character(80) :: line
  do i = 1, 6
    a = 1; b = 2; c = 3; d = 4
    read (*, '(i4,1x,i6,1x,i11,1x,i20)', iostat=stat) a, b, c, d
    print *, a, b, c, d, stat == 0
  end do
  read (*, '(2(i2,1x),i3.3)') a, b, c
  print *, a, b, c
  read (*, '(a)') line
  print *, len_trim(line)
  read (*, '(i5)', iostat=stat) c
  print *, c, stat
  read (*, '(i5)', iostat=stat) c
  print *, stat < 0
end program
