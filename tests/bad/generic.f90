module m
  interface g
    module procedure a
  end interface
contains
  subroutine a(x)
    integer :: x
  end subroutine
end module
program p
  use m
  call g("x")
end program
