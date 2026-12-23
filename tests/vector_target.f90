program vs
  implicit none
  integer :: a(6), v(3), m(4,4), i
  character(3) :: c(4)
  type t
    integer :: x(5)
  end type
  type(t) :: s
  a = 0; v = [5,2,3]
  a(v) = [10,20,30]
  print *, a
  a(v) = a(v(3:1:-1)) + 1
  print *, a
  a(v) = 7
  print *, a
  m = 0
  m(v(2:3), 2) = 5
  m([4,1], [1,3]) = reshape([1,2,3,4],[2,2])
  m(2, [1,4]) = m(2,[4,1]) + [8,9]
  m(1:2, [4,2]) = m(1:2,[2,4])
  do i=1,4
    print '(4i4)', m(i,:)
  end do
  c = 'zzz'
  c([3,1]) = ['ab ', 'cde']
  print *, c
  s%x = 1
  s%x([1,5]) = [3.7, 4.2]
  print *, s%x
  v = [2,3,1]
  v(v) = v
  print *, v
end program
