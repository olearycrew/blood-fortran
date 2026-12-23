module m
  implicit none
  type :: box
    integer, allocatable :: v(:)
    integer :: n = 0
  end type
contains
  subroutine grow(a, n)
    integer, allocatable, intent(inout) :: a(:)
    integer, intent(in) :: n
    integer, allocatable :: t(:)
    allocate(t(n))
    t = 0
    t(:size(a)) = a
    call move_alloc(t, a)
  end subroutine
  subroutine make(a)
    integer, allocatable, intent(out) :: a(:)
    a = [7, 8, 9]
  end subroutine
  subroutine push(b, x)
    type(box), intent(inout) :: b
    integer, intent(in) :: x
    if (.not. allocated(b%v)) allocate(b%v(1))
    if (b%n == size(b%v)) call grow(b%v, 2 * b%n)
    b%n = b%n + 1
    b%v(b%n) = x
  end subroutine
  subroutine opt(a, b, c)
    integer, intent(in) :: a
    integer, intent(in), optional :: b
    character(*), intent(in), optional :: c
    if (present(b) .and. present(c)) then
      print *, a, b, c
    else if (present(b)) then
      print *, a, b
    else if (present(c)) then
      print *, a, c
    else
      print *, a
    end if
  end subroutine
  subroutine pass(a, b)
    integer, intent(in) :: a
    integer, intent(in), optional :: b
    call opt(a, b)
  end subroutine
  subroutine lower(a)
    integer, intent(in) :: a(0:)
    print *, lbound(a), ubound(a), a(0)
  end subroutine
  subroutine chars(c)
    character(len=*), intent(inout) :: c(:)
    integer :: i
    do i = 1, size(c)
      c(i) = c(i)(2:) // "!"
    end do
  end subroutine
  function evens(n) result(r)
    integer, intent(in) :: n
    integer, allocatable :: r(:)
    integer :: i
    allocate(r(0))
    do i = 1, n
      if (mod(i, 2) == 0) r = [r, i]
    end do
  end function
  function greet(who) result(s)
    character(*), intent(in) :: who
    character(:), allocatable :: s
    s = "hello, " // trim(who) // "!"
  end function
  elemental subroutine twice(x, y)
    integer, intent(in) :: x
    integer, intent(out) :: y
    y = 2 * x
  end subroutine
  pure function outerp(a, b) result(c)
    real, intent(in) :: a(:), b(:)
    real :: c(size(a), size(b))
    integer :: j
    do j = 1, size(b)
      c(:, j) = a * b(j)
    end do
  end function
end module
program args
  use m
  implicit none
  integer, allocatable :: a(:)
  integer :: i, y(3), grid(3, 3)
  type(box) :: b, arr(2)
  character(4) :: c(2)
  call make(a)
  call grow(a, 5)
  print *, a
  do i = 1, 5
    call push(b, i * i)
  end do
  print *, b%n, size(b%v), b%v(:b%n)
  call push(arr(2), 3)
  print *, allocated(arr(1)%v), arr(2)%v, arr%n
  call opt(1); call opt(1, 2); call opt(1, c="x"); call opt(1, 2, "yz")
  call pass(5); call pass(5, 6)
  call lower([4, 5, 6])
  c = ["abcd", "wxyz"]
  call chars(c)
  print *, c
  print *, evens(9), size(evens(1))
  print *, greet("world  "), len(greet("a"))
  call twice([1, 2, 3], y)
  print *, y
  print *, outerp([1., 2.], [3., 4., 5.])
  grid = reshape([(i, i = 1, 9)], [3, 3])
  call twice(grid(2, :), grid(2, :))
  print *, grid
  print *, sum(outerp([1., 2.], [3., 4.])), maxval(evens(7))
end program
