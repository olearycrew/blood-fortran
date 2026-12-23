module m
  implicit none
  private
  integer :: a = 1
end module
program p
  use m
  implicit none
  print *, a
end program
