program p
  call s(b=1)
contains
  subroutine s(a)
    integer, intent(in) :: a
    print *, a
  end subroutine
end program
