! Gaussian elimination with partial pivoting: a module, a generic interface,
! allocatable arrays, whole-array expressions and an internal procedure.
module linear
  implicit none
  integer, parameter :: dp = kind(1.0d0)
  interface operator(.solve.)
    module procedure solve
  end interface
contains
  function solve(a0, b0) result(x)
    real(dp), intent(in) :: a0(:, :), b0(:)
    real(dp) :: x(size(b0))
    real(dp), allocatable :: a(:, :)
    integer :: k, p, n

    n = size(b0)
    a = reshape([a0, b0], [n, n + 1])
    do k = 1, n
      p = k - 1 + maxloc(abs(a(k:n, k)), dim=1)
      if (a(p, k) == 0) error stop 'singular matrix'
      if (p /= k) a([k, p], :) = a([p, k], :)
      a(k, k:) = a(k, k:) / a(k, k)
      call clear_column
    end do
    x = a(:, n + 1)
  contains
    subroutine clear_column
      integer :: i
      do i = 1, n
        if (i /= k) a(i, k:) = a(i, k:) - a(i, k) * a(k, k:)
      end do
    end subroutine
  end function
end module

program linsolve
  use linear
  implicit none
  real(dp) :: a(3, 3), b(3), x(3)

  a = transpose(reshape([real(dp) :: 0, 2, 1,  1, -2, -3,  -1, 1, 2], [3, 3]))
  b = [-8, 0, 3]
  x = a .solve. b
  print '("x        =", 3f9.4)', x
  print '("residual =", es9.1)', maxval(abs(matmul(a, x) - b))
end program
