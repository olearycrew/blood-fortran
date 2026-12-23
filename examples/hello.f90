program hello
  implicit none
  integer :: i, s
  s = 0
  do i = 1, 10
    s = s + i*i
  end do
  print *, "Hello from Fortran, compiled by Blood", s, 1.5, 2.5d0
end program
