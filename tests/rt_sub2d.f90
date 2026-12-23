program p
  integer :: a(2, 3), i
  a = 0
  i = 4
  print *, "go"
  a(2, i) = 1
  print *, a
end program
