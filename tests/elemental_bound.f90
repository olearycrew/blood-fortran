! Elemental type-bound procedures applied to arrays of objects.
module m
  implicit none
  type :: cell
    integer :: n = 0
  contains
    procedure :: set, bump, twice, plus
  end type
contains
  elemental subroutine set(self, i)
    class(cell), intent(inout) :: self
    integer, intent(in) :: i
    self%n = i
  end subroutine
  elemental subroutine bump(self)
    class(cell), intent(inout) :: self
    self%n = self%n + 1
  end subroutine
  elemental integer function twice(self)
    class(cell), intent(in) :: self
    twice = 2 * self%n
  end function
  elemental integer function plus(self, i)
    class(cell), intent(in) :: self
    integer, intent(in) :: i
    plus = self%n + i
  end function
end module

program p
  use m
  implicit none
  type(cell) :: a(4), one
  call a%set([3, 1, 4, 1])
  print *, a%n
  call a(2:3)%set(9)
  call a%bump()
  print *, a%n
  call a%set((a(4:1:-1)%n))
  print *, a%n
  print *, a%twice()
  print *, a%plus(100), a(1:2)%plus([1, 2])
  a%n = a(4:1:-1)%twice()
  print *, a%n
  a%n = a%plus(a(4:1:-1)%n)
  print *, a%n, sum(a%twice()), maxval(a(2:)%plus(1))
  one%n = 5
  print *, one%plus([1, 2, 3])
end program
