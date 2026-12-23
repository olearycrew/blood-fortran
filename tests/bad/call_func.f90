program p
  integer :: i
  i = f(1)
  call f(1)
contains
  integer function f(a)
    integer, intent(in) :: a
    f = a
  end function
end program
