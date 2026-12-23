subroutine s(a)
  integer, intent(in) :: a
  a = 1
end subroutine
program p
  call s(1)
end program
