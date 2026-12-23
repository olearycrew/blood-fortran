! Bounds inquiries, substrings of sections, aliasing between the two sides of an assignment.
module sect_m
  implicit none
  integer, target :: base = 11
  integer, pointer :: start => base
  character(9), target :: text = 'some text'
  character(:), pointer :: words => text
  type node
    integer :: v = 1
    integer, pointer :: p => base
  end type
contains
  subroutine show(name, a)
    character(*), intent(in) :: name
    integer, intent(in) :: a(-1:)
    print *, name, lbound(a), ubound(a), size(a), a
  end subroutine
  subroutine explicit(a, n)
    integer, intent(in) :: n
    integer, intent(in) :: a(2, n)
    print *, a
  end subroutine
  subroutine change(x, y)
    character(*), intent(in) :: x
    character(*), intent(inout) :: y
    y = 'gone'
    y(5:) = x(1:3)
  end subroutine
  elemental subroutine twice(x, y)
    integer, intent(in) :: x
    integer, intent(out) :: y
    y = 2*x
  end subroutine
  function label(n)
    integer, intent(in) :: n
    character(n), pointer :: label
    allocate (label)
    label = repeat('*', n)
  end function
end module

program sections
  use sect_m
  implicit none
  character(6) :: c(3) = ['abcdef', 'ghijkl', 'mnopqr']
  character(:), allocatable :: d(:)
  character(8) :: s
  integer :: a(0:4) = [1, 2, 3, 4, 5], m(2, 3), i, idx(4)
  integer, allocatable :: r(:), e(:)
  integer, parameter :: imp(5:*) = [1, 2, 3]
  type(node), target :: n(0:3)
  integer, pointer :: q(:), w
  real :: x(3), nan, y

  print *, c(:)(2:3), '|', c(3:1:-2)(5:)
  c(:)(1:2) = c(2)(2:3)
  print *, c
  c(1:2)(3:4) = ['XY', 'ZW']
  print *, c
  d = c(:)(3:5)
  d = '<'//d//'>'
  print *, len(d), d
  d = [(repeat('x', 2)//char(64 + i), i=1, 3)]
  print *, len(d), d, spread(d(2), 1, 2)

  print *, lbound(a), ubound(a), lbound(a(1:)), ubound(a(1:)), lbound(n%v), ubound(n%v)
  print *, lbound(imp), ubound(imp), lbound(a(3:2)), ubound(a(3:2))
  call show('slice', a(1:3))
  allocate (r(3:5), source=[7, 8, 9])
  e = r
  print *, lbound(e), ubound(e), e
  allocate (q(5:4))
  print *, lbound(q), ubound(q), associated(q, q)

  a(1:4) = a(0:3)
  print *, a
  a = a(2)*a
  print *, a
  call twice((a(0:3)), a(1:4))
  print *, a
  m = reshape([1, 2, 3, 4, 5, 6], [2, 3])
  call explicit(transpose(m(:, 1:2)), 2)
  idx = [2, 4, 1, 3]
  forall (i=1:4) idx(idx(i)) = i
  print *, idx
  s = '12345678'
  call change(trim(s), s)
  print *, s
  call change((s), s)
  print *, s

  q => n%v
  n(2)%v = 5
  print *, lbound(q), q, associated(q)
  w => n(1)%p
  print *, start, w, associated(w, base), words, len(words)
  print *, len(label(4)), label(3)

  nan = 0
  nan = nan/nan
  y = 0
  x = [nan, -1.0/y, nan]
  print *, maxval(x), minval(x), maxloc(x), maxval(x, mask=.false.)
  print *, maxloc(['b', 'z', 'c']), minloc(['b', 'z', 'c'], dim=1), maxloc(a, kind=8)
end program
