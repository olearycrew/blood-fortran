program p
  integer, allocatable :: a(:)
  integer :: b(4)
  a = [1, 2, 3]
  print *, "go"
  b = a(:2)
  print *, b
end program
