program p
  integer, parameter :: t(3) = [5,6,7], u(0:1) = [4,8], w(4) = [(i,i=1,4)]
  type c
    integer :: x(t(1):t(2)+1)
  end type
  type(c) :: q
  integer(u(1)) :: big
  real(kind=u(0)) :: r
  print *, lbound(q%x), ubound(q%x), kind(big), kind(r), w(2)
  select case (6)
  case (t(2))
    print *, 'six'
  end select
end program
