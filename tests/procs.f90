module shapes
  implicit none
  private
  real, parameter, public :: pi = 3.14159265
  integer, public, save :: calls = 0
  public :: area, swap, fact, apply, fib, describe
  interface area
    module procedure circle, rect
  end interface
contains
  real function circle(r)
    real, intent(in) :: r
    calls = calls + 1
    circle = pi * r * r
  end function
  function rect(a, b) result(s)
    real, intent(in) :: a, b
    real :: s
    calls = calls + 1
    s = a * b
  end function rect
  subroutine swap(a, b)
    integer, intent(inout) :: a, b
    integer :: t
    t = a; a = b; b = t
  end subroutine
  recursive function fact(n) result(f)
    integer, intent(in) :: n
    integer(8) :: f
    if (n <= 1) then
      f = 1
    else
      f = n * fact(n - 1)
    end if
  end function
  recursive integer function fib(n) result(f)
    integer, value :: n
    if (n < 2) then
      f = n
      return
    end if
    f = fib(n - 1) + fib(n - 2)
  end function
  real function apply(f, x)
    interface
      real function f(x)
        real, intent(in) :: x
      end function
    end interface
    real, intent(in) :: x
    apply = f(x)
  end function
  subroutine describe(a, name, scale)
    integer, intent(in) :: a(:)
    character(*), intent(in) :: name
    integer, intent(in), optional :: scale
    integer :: k
    k = 1
    if (present(scale)) k = scale
    print *, name, len(name), size(a), a * k
  end subroutine
end module

program procs
  use shapes
  implicit none
  integer :: i, j, a(4), m(2, 3)
  integer, external :: addup
  real :: x
  i = 1; j = 2
  call swap(i, j)
  print *, i, j, area(1.0), area(2.0, 3.0), calls
  print *, fact(15), fib(20)
  print *, apply(square, 3.0), apply(half, 3.0)
  a = [1, 2, 3, 4]
  call swap(a(1), a(4))
  call describe(a, "all")
  call describe(a(1:4:2), "odd ones", 10)
  call describe(scale=2, name="kw", a=a(2:3))
  m = 0
  call fill(m, 2, 3)
  print *, m
  call fill(m(:, 2:3), 2, 2)
  print *, m
  call explicit(a(2), 3)
  print *, a
  x = 0.0
  call bump(x); call bump(x)
  print *, x
  print *, counter()
  print *, counter()
  print *, triple([1, 2, 3]), triple(5)
  print *, vec(3)
  call legacy(a, 4)
  print *, a, addup(a, 4)
contains
  real function square(x)
    real, intent(in) :: x
    square = x * x
  end function
  real function half(x)
    real, intent(in) :: x
    half = x / 2
  end function
  subroutine fill(q, r, c)
    integer, intent(in) :: r, c
    integer, intent(out) :: q(r, c)
    integer :: i, j
    do j = 1, c
      do i = 1, r
        q(i, j) = i * j
      end do
    end do
  end subroutine
  subroutine explicit(z, n)
    integer :: n, z(*)
    z(1:n) = -z(1:n)
  end subroutine
  subroutine bump(y)
    real, intent(inout) :: y
    y = y + 1.5
  end subroutine
  integer function counter()
    integer, save :: n = 10
    n = n + 1
    counter = n
  end function
  elemental integer function triple(k)
    integer, intent(in) :: k
    triple = 3 * k
  end function
  function vec(n) result(v)
    integer, intent(in) :: n
    integer :: v(n), i
    v = [(i, i = n, 1, -1)]
  end function
end program

subroutine legacy(a, n)
  integer n, a(n)
  a(1) = 99
end subroutine

integer function addup(a, n)
  integer n, a(n), i
  addup = 0
  do i = 1, n
    addup = addup + a(i)
  end do
end function
