! Generics that come from several places are combined.
module ints
  implicit none
  type :: money
    integer :: cents = 0
  end type
  interface operator(+)
    module procedure add_money
  end interface
  interface show
    module procedure show_int
  end interface
  interface sqrt
    module procedure sqrt_money
  end interface
  interface random_number
    module procedure fixed
  end interface
contains
  elemental type(money) function add_money(a, b)
    type(money), intent(in) :: a, b
    add_money%cents = a%cents + b%cents
  end function
  subroutine show_int(i)
    integer, intent(in) :: i
    print *, 'int', i
  end subroutine
  type(money) function sqrt_money(m)
    type(money), intent(in) :: m
    sqrt_money%cents = nint(sqrt(real(m%cents)))
  end function
  subroutine fixed(m)
    type(money), intent(out) :: m
    m%cents = 4
  end subroutine
end module

module vecs
  implicit none
  private
  public :: vec, operator(+), show, clash
  type :: vec
    real :: x, y
  end type
  interface vec
    module procedure from_int
  end interface
  interface operator(+)
    module procedure add_vec
  end interface
  interface show
    module procedure show_vec
  end interface
  interface clash
    module procedure first
  end interface
contains
  type(vec) function from_int(i)
    integer, intent(in) :: i
    from_int = vec(real(i), -real(i))
  end function
  type(vec) function add_vec(a, b)
    type(vec), intent(in) :: a, b
    add_vec = vec(a%x + b%x, a%y + b%y)
  end function
  subroutine show_vec(v)
    type(vec), intent(in) :: v
    print *, 'vec', v%x, v%y
  end subroutine
  integer function first(i)
    integer, intent(in) :: i
    first = inner()
  contains
    integer function inner()
      inner = i + 1
    end function
  end function
end module

module scoped_extra
  implicit none
  interface show
    module procedure show_text
  end interface
contains
  subroutine show_text(s)
    character(*), intent(in) :: s
    print *, 'text ', s
  end subroutine
end module

module ordered
  implicit none
  type :: box
    integer :: n = 0
  contains
    generic :: operator(<) => less
    generic :: put => put_int, put_real
    procedure :: less => box_less
    procedure :: put_int, put_real
  end type
contains
  logical function box_less(a, b)
    class(box), intent(in) :: a, b
    box_less = a%n < b%n
  end function
  subroutine put_int(self, i)
    class(box), intent(inout) :: self
    integer, intent(in) :: i
    self%n = i
  end subroutine
  subroutine put_real(self, r)
    class(box), intent(inout) :: self
    real, intent(in) :: r
    self%n = int(r) * 10
  end subroutine
end module

integer function first(i)
  integer, intent(in) :: i
  first = inner()
contains
  integer function inner()
    inner = i * 100
  end function
end function

program p
  use ints
  use vecs
  use ordered
  implicit none
  interface
    integer function first(i)
      integer, intent(in) :: i
    end function
  end interface
  type(money) :: m
  type(vec) :: v
  type(box) :: a, b
  real :: r
  logical(8) :: big
  m = money(5) + money(20)
  v = vec(3) + vec(x=1.0, y=2.0) + vec(0.5, 0.25)
  call show(m%cents)
  call show(v)
  m = sqrt(m)
  print *, m%cents, sqrt(16.0)
  call random_number(m)
  call random_number(r)
  print *, m%cents, r >= 0 .and. r < 1
  call a%put(3)
  call b%put(1.5)
  print *, a < b, b < a
  print *, clash(1), first(1)
  big = .true._8
  print *, big, kind(.false._1), kind(big)
  call scoped()
contains
  subroutine scoped()
    use scoped_extra
    call show('text')
    call show(7)
  end subroutine
end program
