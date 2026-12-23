program p
  implicit none
  character(80) :: m
  character(8) :: buf
  integer :: i, x
  m = 'untouched'
  read(*, *, iostat=i, iomsg=m) x
  print *, i, trim(m)
  m = 'untouched'
  write(buf, '(i4)', iostat=i, iomsg=m) 5
  print *, i, trim(m)
  buf = '12x4'
  read(buf, '(i4)', iostat=i, iomsg=m) x
  print *, i, trim(m)
  write(buf, '(a)', iostat=i, iomsg=m) 'longer than eight'
  print *, i, trim(m)
end program
