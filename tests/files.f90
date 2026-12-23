program files
  implicit none
  integer :: u, i, ios, n
  real :: x, y
  character(30) :: line, name
  open (newunit=u, file="data.txt", status="replace", action="write")
  do i = 1, 3
    write (u, *) i, i * 1.5
  end do
  write (u, '(a)') "text here"
  close (u)
  open (unit=11, file="data.txt", status="old")
  n = 0
  do
    read (11, *, iostat=ios) i, x
    if (ios /= 0) exit
    n = n + 1
    print *, i, x
  end do
  print *, n, ios > 0
  rewind (11)
  do
    read (11, '(a)', end=99) line
    print *, "[", trim(line), "]"
  end do
99 close (11)
  read (*, *) i, x, name
  print *, i, x, name
  read (*, *) x, y
  print *, x, y
  read (*, '(i3, f5.2, a4)') i, x, name
  print *, i, x, name
  read (*, *) i, i
  print *, i
  read (*, *, iostat=ios) i
  print *, ios > 0
  read (*, *, iostat=ios) i
  print *, ios
  open (12, file="missing.txt", status="old", iostat=ios)
  print *, ios /= 0
  open (13, file="data.txt", position="append")
  write (13, '(a)') "more"
  close (13)
  open (13, file="data.txt")
  n = 0
  do
    read (13, *, end=5)
    n = n + 1
  end do
5 print *, n
end program
