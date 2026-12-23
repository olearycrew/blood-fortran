! Run-time polymorphism: an abstract type, overriding and SELECT TYPE.
module shape_types
  implicit none
  type, abstract :: shape
    character(:), allocatable :: name
  contains
    procedure(area_of), deferred :: area
    procedure :: describe
  end type
  abstract interface
    real function area_of(self)
      import :: shape
      class(shape), intent(in) :: self
    end function
  end interface
  type, extends(shape) :: circle
    real :: radius
  contains
    procedure :: area => circle_area
  end type
  type, extends(shape) :: box
    real :: width, height
  contains
    procedure :: area => box_area
  end type
  type :: slot
    class(shape), allocatable :: item
  end type
contains
  real function circle_area(self)
    class(circle), intent(in) :: self
    circle_area = acos(-1.0) * self%radius**2
  end function
  real function box_area(self)
    class(box), intent(in) :: self
    box_area = self%width * self%height
  end function
  subroutine describe(self)
    class(shape), intent(in) :: self
    select type (self)
    type is (circle)
      print '(a, ": radius ", f0.2, ", area ", f0.3)', self%name, self%radius, self%area()
    class default
      print '(a, ": area ", f0.3)', self%name, self%area()
    end select
  end subroutine
end module

program shapes
  use shape_types
  implicit none
  type(slot) :: list(3)
  real :: total
  integer :: i

  allocate(list(1)%item, source=circle(name='coin', radius=1.5))
  allocate(list(2)%item, source=box(name='door', width=0.9, height=2.1))
  allocate(list(3)%item, source=circle(name='plate', radius=12.0))
  total = 0
  do i = 1, size(list)
    call list(i)%item%describe()
    total = total + list(i)%item%area()
  end do
  print '("total area ", f0.3)', total
end program
