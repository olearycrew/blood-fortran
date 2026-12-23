program p
  integer :: i
  i = 1
  select case (i)
  case (1:3)
    print *, 1
  case (2)
    print *, 2
  end select
end program
