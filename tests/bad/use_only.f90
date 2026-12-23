module m
  integer :: a
end module
program p
  use m, only: b
  print *, 1
end program
