module geom
  implicit none
  type :: point
    real :: x = 0.0, y = 0.0
  end type
  type, extends(point) :: point3
    real :: z = 1.0
  end type
  type :: node
    integer :: val
    type(node), pointer :: next => null()
  end type
  type :: poly
    character(8) :: name
    type(point) :: pts(3)
    integer, allocatable :: tag(:)
  contains
    procedure :: count => poly_count
    procedure :: shift
  end type
contains
  integer function poly_count(self)
    class(poly), intent(in) :: self
    poly_count = size(self%pts)
  end function
  subroutine shift(self, dx)
    class(poly), intent(inout) :: self
    real, intent(in) :: dx
    self%pts%x = self%pts%x + dx
  end subroutine
  type(point) function mid(a, b)
    type(point), intent(in) :: a, b
    mid = point((a%x + b%x) / 2, (a%y + b%y) / 2)
  end function
end module
program types
  use geom
  implicit none
  type(point) :: a, b, c, arr(3)
  type(point3) :: q
  type(poly) :: p, p2
  type(node), pointer :: head, cur, tmp
  integer, target :: t(5)
  integer, pointer :: r(:), s
  integer :: i
  a = point(1.0, 2.0)
  b = point(y=4.0, x=3.0)
  c = mid(a, b)
  print *, a, b, c, q%x, q%z
  arr = a
  arr(2)%y = 9
  print *, arr%y, arr(2)
  p%name = "tri"
  p%pts = arr
  p%tag = [4, 5, 6]
  call p%shift(10.0)
  p2 = p
  p2%tag(1) = 0
  print *, p%name, p%count(), p%pts%x, p%tag, p2%tag, size(p2%tag)
  nullify(head)
  do i = 1, 4
    allocate(tmp)
    tmp%val = i * i
    tmp%next => head
    head => tmp
  end do
  cur => head
  do while (associated(cur))
    print *, cur%val
    cur => cur%next
  end do
  t = [1, 2, 3, 4, 5]
  r => t(1:5:2)
  r = r * 10
  s => t(2)
  s = 77
  print *, t, r, associated(r), size(r), associated(s, t(2))
  nullify(r)
  print *, associated(r)
  associate (u => t(3), v => a%x + 1)
    u = -1
    print *, u, v
  end associate
  block
    integer :: t
    t = 5
    print *, t
  end block
  print *, t
end program
