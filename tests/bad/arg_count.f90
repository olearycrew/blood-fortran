program p
  call s(1, 2)
contains
  subroutine s(a)
    integer, intent(in) :: a
    print *, a
  end subroutine
end program
