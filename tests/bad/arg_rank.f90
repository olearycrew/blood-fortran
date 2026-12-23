program p
  integer :: x(2, 2)
  call s(x)
contains
  subroutine s(a)
    integer, intent(in) :: a(:)
    print *, a
  end subroutine
end program
