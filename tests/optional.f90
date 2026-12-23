! Absent optional arguments, passed on, through elemental calls and into intrinsics.
module opt_m
  implicit none
  type cell
    integer :: n = 7
    integer, allocatable :: v(:)
  end type
contains
  elemental integer function scaled(x, k)
    integer, intent(in) :: x
    integer, intent(in), optional :: k
    scaled = x
    if (present(k)) scaled = x*k
  end function
  function total(x, k, mask) result(r)
    integer, intent(in) :: x(:)
    integer, intent(in), optional :: k
    logical, intent(in), optional :: mask(:)
    integer :: r
    r = sum(scaled(x, k), mask)
  end function
  integer function biggest(a, b, c)
    integer, intent(in) :: a, b
    integer, intent(in), optional :: c
    biggest = max(a, b, c)
  end function
  integer function where_is(s, t, back)
    character(*), intent(in) :: s, t
    logical, intent(in), optional :: back
    where_is = index(s, t, back)
  end function
  subroutine reset(c, list, n)
    integer, intent(in) :: n
    type(cell), intent(out), optional :: c
    type(cell), intent(out), optional :: list(n)
    if (present(c)) print *, 'c', c%n, allocated(c%v)
    if (present(list)) print *, 'list', list%n
  end subroutine
  subroutine fill(a)
    integer, allocatable, intent(out), optional :: a(:)
    if (.not. present(a)) then
      print *, 'nothing to fill'
      return
    end if
    print *, 'was reset', .not. allocated(a)
    a = [1, 2, 3]
  end subroutine
  subroutine relay(a)
    integer, allocatable, intent(inout), optional :: a(:)
    call fill(a)
  end subroutine
  subroutine outer(x)
    integer, optional :: x
    call inner()
  contains
    subroutine inner()
      if (present(x)) then
        print *, 'host has', x
      else
        print *, 'host has none'
      end if
    end subroutine
  end subroutine
end module

program optional_args
  use opt_m
  implicit none
  type(cell) :: c, l(2)
  integer, allocatable :: a(:), k
  integer, pointer :: p => null()
  print *, total([1, 2, 3]), total([1, 2, 3], 10), total([1, 2, 3], mask=[.true., .false., .true.])
  print *, total([1, 2, 3], k), total([1, 2, 3], p)
  allocate (k, source=5)
  print *, total([1, 2, 3], k)
  print *, biggest(1, 2), biggest(1, 2, 3)
  print *, where_is('banana', 'an'), where_is('banana', 'an', .true.)
  c%n = 1
  c%v = [1]
  l%n = 3
  call reset(c, n=2)
  call reset(list=l, n=2)
  call reset(n=0)
  a = [9]
  call relay()
  call relay(a)
  print *, a
  call outer(2)
  call outer()
end program
