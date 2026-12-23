program p
  integer, allocatable :: a(:)
  integer :: s
  deallocate(a, stat=s)
  print *, s /= 0
  allocate(a(2), stat=s)
  print *, s
  allocate(a(2), stat=s)
  print *, s /= 0
  deallocate(a)
  deallocate(a)
end program
