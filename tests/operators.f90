module vec
  implicit none
  private
  public :: v2, operator(+), operator(-), operator(*), operator(.dot.), operator(==), assignment(=), operator(.neg.), show
  type :: v2
    real :: x = 0, y = 0
  contains
    procedure, private :: scaled
    generic :: operator(/) => scaled
    procedure :: seti
    procedure :: setr
    generic :: set => seti, setr
  end type
  interface operator(+)
    module procedure add
  end interface
  interface operator(-)
    module procedure sub, minus
  end interface
  interface operator(*)
    module procedure mul_rv, mul_vr
  end interface operator(*)
  interface operator(.dot.)
    module procedure dot
  end interface
  interface operator(.neg.)
    module procedure minus
  end interface
  interface operator(==)
    module procedure same
  end interface
  interface assignment(=)
    module procedure from_array, from_real
  end interface
contains
  elemental type(v2) function add(a, b)
    type(v2), intent(in) :: a, b
    add = v2(a%x + b%x, a%y + b%y)
  end function
  elemental type(v2) function sub(a, b)
    type(v2), intent(in) :: a, b
    sub = v2(a%x - b%x, a%y - b%y)
  end function
  elemental type(v2) function minus(a)
    type(v2), intent(in) :: a
    minus = v2(-a%x, -a%y)
  end function
  elemental type(v2) function mul_rv(r, a)
    real, intent(in) :: r
    type(v2), intent(in) :: a
    mul_rv = v2(r * a%x, r * a%y)
  end function
  elemental type(v2) function mul_vr(a, r)
    type(v2), intent(in) :: a
    real, intent(in) :: r
    mul_vr = r * a
  end function
  elemental real function dot(a, b)
    type(v2), intent(in) :: a, b
    dot = a%x * b%x + a%y * b%y
  end function
  elemental logical function same(a, b)
    type(v2), intent(in) :: a, b
    same = a%x == b%x .and. a%y == b%y
  end function
  subroutine from_array(a, r)
    type(v2), intent(out) :: a
    real, intent(in) :: r(2)
    a%x = r(1); a%y = r(2)
  end subroutine
  subroutine from_real(a, r)
    type(v2), intent(out) :: a
    real, intent(in) :: r
    a%x = r; a%y = r
  end subroutine
  type(v2) function scaled(a, k)
    class(v2), intent(in) :: a
    real, intent(in) :: k
    scaled = v2(a%x / k, a%y / k)
  end function
  subroutine seti(self, i)
    class(v2), intent(inout) :: self
    integer, intent(in) :: i
    self%x = i; self%y = -i
  end subroutine
  subroutine setr(self, r)
    class(v2), intent(inout) :: self
    real, intent(in) :: r
    self%x = r; self%y = r / 2
  end subroutine
  subroutine show(s, a)
    character(*), intent(in) :: s
    type(v2), intent(in) :: a
    print '(a, 2f8.3)', s, a%x, a%y
  end subroutine
end module
program operators
  use vec
  implicit none
  type(v2) :: a, b, c, z(3)
  integer :: i
  a = [1.0, 2.0]
  b = 3.0
  c = a + b * 2.0 - 0.5 * a
  call show("c", c)
  call show("-c", -c)
  call show("neg", .neg. c)
  call show("div", c / 2.0)
  print *, a .dot. b, a == b, a == a, 1 + 2 == 3, ((a + b) .dot. (a - b)) > 0.0
  z = [a, b, c]
  z = z + z
  do i = 1, 3
    call show("z", z(i))
  end do
  call a%set(4)
  call show("seti", a)
  call a%set(5.0)
  call show("setr", a)
end program
