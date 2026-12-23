program arrays
  implicit none
  integer, parameter :: n = 5
  integer :: a(n), b(0:4), m(3, 4), i, j
  real :: r(2, 3), v(3), w(2)
  integer, allocatable :: p(:), q(:, :)
  logical :: l(n)
  integer :: t(3, 3, 2)
  a = [1, 2, 3, 4, 5]
  b = a * 2 + 1
  print *, a, b
  print *, a(2:4), a(5:1:-2), b(0), b(4), sum(a), product(a), maxval(b), minval(b)
  m = reshape([(i, i = 1, 12)], [3, 4])
  print *, m
  print *, m(2, :), m(:, 3), m(1:3:2, 2:3)
  print *, shape(m), size(m), size(m, 1), lbound(b), ubound(b), lbound(b, 1)
  print *, sum(m, 1), sum(m, dim=2), maxloc(a), minloc(b, 1), maxval(m, 2)
  r = 1.5; v = [1.0, 2.0, 3.0]
  w = matmul(r, v)
  print *, w, dot_product(v, v), transpose(r)
  a(2:5) = a(1:4)
  print *, a
  a = [5, 4, 3, 2, 1]
  a = a(5:1:-1)
  print *, a
  l = a > 2
  print *, l, count(l), any(l), all(l), pack(a, l)
  where (a > 3)
    a = 0
  elsewhere (a == 1)
    a = -1
  elsewhere
    a = a * 10
  end where
  print *, a
  allocate(p(3))
  p = 7
  print *, p, allocated(p), allocated(q), size(p)
  p = [1, 2, 3, 4, 5, 6]
  print *, size(p), p
  deallocate(p)
  print *, allocated(p)
  allocate(q(2, -1:1), source=9)
  q(1, :) = [1, 2, 3]
  print *, q, lbound(q), ubound(q)
  t = 0
  do i = 1, 3
    do j = 1, 3
      t(i, j, :) = i * 10 + j
    end do
  end do
  print *, t(:, :, 2), sum(t), t(2, 2:3, 1)
  print *, cshift([1, 2, 3, 4], 1), eoshift([1, 2, 3, 4], -1), spread([1, 2], 1, 2)
  print *, [real :: 1, 2], [(i * i, i = 1, 5)], [((i + j, i = 1, 2), j = 1, 2)]
  print *, merge([1, 2, 3], [4, 5, 6], [.true., .false., .true.]), unpack([9, 8], [.true., .false., .true.], [0, 0, 0])
  print *, norm2([3.0, 4.0]), sum([1, 2, 3], mask=[.true., .false., .true.]), findloc([3, 4, 5], 4)
  a = a([5, 4, 3, 2, 1])
  print *, a
  forall (i = 1:3) m(i, i) = 0
  print *, m(:, 1:3)
  print *, reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
  print *, sqrt(real([1, 4, 9])), abs([-1, 2, -3]), mod([5, 6, 7], 3)
end program
