! MATMUL must agree with the loops that define it, whatever the shape or stride. The values are
! small integers, so every sum is exact in any order.
program matmul_shapes
  implicit none
  integer, parameter :: sizes(9) = [0, 1, 2, 3, 5, 8, 11, 97, 259]
  integer :: a, b, c, wrong
  real(8) :: huge_, r(2, 2), s(2, 2), t(2, 2)
  wrong = 0
  do a = 1, size(sizes)
    do b = 1, size(sizes)
      do c = 1, size(sizes)
        if (sizes(a) + sizes(b) + sizes(c) > 400) cycle
        call check8(sizes(a), sizes(b), sizes(c))
        call check4(sizes(a), sizes(b), sizes(c))
      end do
    end do
  end do
  print *, wrong
  ! Infinities, NaN and signed zeros in lanes next to each other.
  huge_ = huge(1d0)
  r = reshape([huge_ * 2, 1d0, 0d0, -0d0], [2, 2])
  s = reshape([0d0, 1d0, 2d0, -3d0], [2, 2])
  t = matmul(r, s)
  print *, t(1, 1) /= t(1, 1), t(2, 1), t(1, 2) > huge_, t(2, 2)
  s = reshape([1d0, 0d0, -1d0, 1d0], [2, 2])
  s = matmul(s, s)
  print *, s
  call fixed
contains
  ! Constant extents, on both sides of the size where the runtime takes over.
  subroutine fixed
    real(8) :: x(70, 65), y(65, 71), z(70, 71), p(20, 20)
    integer :: i, j
    do j = 1, 65
      x(:, j) = [(i - j, i = 1, 70)]
      y(j, :) = [(mod(i * j, 9), i = 1, 71)]
    end do
    z = matmul(x, y)
    print *, sum(z), z(70, 71), z(1, 1), z(33, 34)
    p = 1
    do i = 1, 3
      p = matmul(p, p) / 20
    end do
    print *, sum(p)
  end subroutine
  subroutine check8(m, k, n)
    integer, intent(in) :: m, k, n
    real(8) :: x(m, k), y(k, n), z(m, n), w(m, n), wide(2 * m + 1, k)
    integer :: i, j, l
    call random_number(x)
    call random_number(y)
    x = aint(200 * x) - 100
    y = aint(200 * y) - 100
    w = 0
    do j = 1, n
      do l = 1, k
        do i = 1, m
          w(i, j) = w(i, j) + x(i, l) * y(l, j)
        end do
      end do
    end do
    z = matmul(x, y)
    if (any(z /= w)) wrong = wrong + 1
    wide = 1d300
    wide(2:2 * m:2, k:1:-1) = x
    z = 7
    z = matmul(wide(2:2 * m:2, k:1:-1), y)
    if (any(z /= w)) wrong = wrong + 1
    z(m:1:-1, :) = matmul(x(m:1:-1, :), y)
    if (any(z /= w)) wrong = wrong + 1
  end subroutine
  subroutine check4(m, k, n)
    integer, intent(in) :: m, k, n
    real :: x(m, k), y(k, n), z(m, n), w(m, n), wide(k, 3 * n + 1)
    integer :: i, j, l
    call random_number(x)
    call random_number(y)
    x = aint(20 * x) - 10
    y = aint(20 * y) - 10
    w = 0
    do j = 1, n
      do l = 1, k
        do i = 1, m
          w(i, j) = w(i, j) + x(i, l) * y(l, j)
        end do
      end do
    end do
    z = matmul(x, y)
    if (any(z /= w)) wrong = wrong + 1
    wide = 1e30
    wide(k:1:-1, 3:3 * n:3) = y
    z = matmul(x, wide(k:1:-1, 3:3 * n:3))
    if (any(z /= w)) wrong = wrong + 1
  end subroutine
end program
