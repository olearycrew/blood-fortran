! Less common edit descriptors, repeat counts in list input, I/O errors caught by the program.
program ioedit
  implicit none
  integer :: a(6), i, stat
  real :: x, y
  character(20) :: s, t(2)
  character(60) :: fmt
  a = -1
  s = '2*7 3* 4*5 /'
  read (s, *) a
  print *, a
  t = ''
  s = "2*'ab c'"
  read (s, *) t
  print *, t
  read (s(1:1), '(z1)') i
  s = 'fF0aB'
  read (s, '(z2,z3)') i, a(1)
  print *, i, a(1)
  s = '    1   2.5   7'
  read (s, '(i5,f6.3,i4)') a(1), x, a(2)
  print *, a(1:2), x
  write (s, '(z8)') 1.5
  read (s, '(z8)') y
  print *, s, y
  write (*, '(a,$)') 'same '
  write (*, '(a)') 'line'
  write (*, '(e0.3,1x,g0.3,1x,g0.4,1x,es0.2)') 0.00123, 0.3, 1.0e10, 1234.5
  write (*, '(1pe9.0e2,1x,1pg9.0e2)') 0.06, 243.0
  fmt = '(foo)'
  write (s, fmt, iostat=stat) 1
  print *, stat > 0
  write (s, '(e10.0)', iostat=stat) 1.0
  print *, stat
  open (20, file='ioedit.tmp')
  write (20, *) 1
  close (20)
  open (20, file='ioedit.tmp', action='read')
  write (20, *, iostat=stat) 2
  print *, stat > 0
  close (20, status='delete')
  i = 5
  open (newunit=i, file='ioedit.none', status='old', iostat=stat)
  print *, i, stat
end program
