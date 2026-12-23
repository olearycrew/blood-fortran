module shapes
  implicit none
  type, abstract :: shape
    character(8) :: name = "?"
  contains
    procedure(area_i), deferred :: area
    procedure :: describe
    procedure :: sides => no_sides
  end type
  abstract interface
    real function area_i(self)
      import :: shape
      class(shape), intent(in) :: self
    end function
  end interface
  type, extends(shape) :: circle
    real :: r = 1.0
  contains
    procedure :: area => circle_area
  end type
  type, extends(shape) :: rect
    real :: w, h
  contains
    procedure :: area => rect_area
    procedure :: sides => rect_sides
    procedure :: scale => rect_scale
  end type
  type, extends(rect) :: square
  contains
    procedure :: describe => square_describe
  end type
  type :: holder
    class(shape), allocatable :: s
  end type
contains
  integer function no_sides(self)
    class(shape), intent(in) :: self
    no_sides = 0
  end function
  integer function rect_sides(self)
    class(rect), intent(in) :: self
    rect_sides = 4
  end function
  real function circle_area(self)
    class(circle), intent(in) :: self
    circle_area = 3.0 * self%r**2
  end function
  real function rect_area(self)
    class(rect), intent(in) :: self
    rect_area = self%w * self%h
  end function
  subroutine rect_scale(self, f)
    class(rect), intent(inout) :: self
    real, intent(in) :: f
    self%w = self%w * f
    self%h = self%h * f
  end subroutine
  subroutine describe(self)
    class(shape), intent(in) :: self
    print *, "shape ", self%name, self%area(), self%sides()
  end subroutine
  subroutine square_describe(self)
    class(square), intent(in) :: self
    print *, "a square of side ", self%w
    call self%rect%describe()
  end subroutine
  subroutine show(s)
    class(shape), intent(in) :: s
    call s%describe()
    select type (s)
    type is (circle)
      print *, "circle, r =", s%r
    class is (rect)
      print *, "some rect", s%w, s%h
    class default
      print *, "unknown"
    end select
  end subroutine
  subroutine grow(s)
    class(shape), intent(inout) :: s
    select type (q => s)
    type is (circle)
      q%r = q%r + 1
    class is (rect)
      call q%scale(2.0)
    end select
  end subroutine
end module
program poly
  use shapes
  implicit none
  type(circle), target :: c
  type(rect) :: r
  type(square) :: q
  type(holder) :: box(3), copy
  class(shape), allocatable :: any_, other
  class(shape), pointer :: p
  integer :: i
  c%name = "circ"; c%r = 2
  r = rect("rect", 2.0, 3.0)
  q%name = "sq"; q%w = 4; q%h = 4
  call show(c); call show(r); call show(q)
  call grow(c); call grow(r); call grow(q)
  print *, c%r, r%w, q%h
  allocate (circle :: box(1)%s)
  allocate (box(2)%s, source=r)
  allocate (box(3)%s, source=q)
  do i = 1, 3
    call show(box(i)%s)
  end do
  copy = box(3)
  call grow(copy%s)
  print *, copy%s%area(), box(3)%s%area()
  allocate (square :: any_)
  any_%name = "dyn"
  select type (any_)
  type is (square)
    any_%w = 1.5; any_%h = 1.5
  end select
  call show(any_)
  other = any_
  any_ = c
  print *, other%area(), any_%area(), any_%sides()
  p => c
  print *, p%area(), associated(p)
  c%r = 10
  print *, p%area()
end program
