program p
  integer, allocatable :: a(:)
  allocate(a(2))
  print *, "before"
  allocate(a(2))
  print *, "after"
end program
