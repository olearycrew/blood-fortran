program p
  call s(1)
contains
  subroutine s(a)
    integer, intent(out) :: a
    a = 1
  end subroutine
end program
