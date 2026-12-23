module sorting
  implicit none
contains
  recursive subroutine quicksort(a)
    real, intent(inout) :: a(:)
    real :: p, t
    integer :: i, j
    if (size(a) <= 1) return
    p = a((1 + size(a)) / 2)
    i = 0; j = size(a) + 1
    do
      do
        i = i + 1
        if (a(i) >= p) exit
      end do
      do
        j = j - 1
        if (a(j) <= p) exit
      end do
      if (i >= j) exit
      t = a(i); a(i) = a(j); a(j) = t
    end do
    call quicksort(a(:i-1))
    call quicksort(a(j+1:))
  end subroutine
  subroutine solve(a, b, x, ok)
    real(8), intent(in) :: a(:, :), b(:)
    real(8), intent(out) :: x(:)
    logical, intent(out) :: ok
    real(8) :: m(size(b), size(b) + 1), row(size(b) + 1)
    integer :: n, i, k(1), p
    n = size(b)
    m(:, 1:n) = a
    m(:, n + 1) = b
    ok = .false.
    do i = 1, n
      k = maxloc(abs(m(i:n, i)))
      p = k(1) + i - 1
      if (abs(m(p, i)) < 1d-12) return
      row = m(i, :); m(i, :) = m(p, :); m(p, :) = row
      m(i, :) = m(i, :) / m(i, i)
      do p = 1, n
        if (p /= i) m(p, :) = m(p, :) - m(p, i) * m(i, :)
      end do
    end do
    x = m(:, n + 1)
    ok = .true.
  end subroutine
end module
program algos
  use sorting
  implicit none
  real :: v(12)
  real(8) :: a(3, 3), x(3), y, h
  logical :: ok, sieve(100)
  integer :: i, j, gen
  integer, dimension(0:7, 0:7) :: life, nb
  complex(8) :: z, c
  character(40) :: row
  v = [(mod(i * 37.5, 11.0), i = 1, 12)]
  call quicksort(v)
  print '(12f6.2)', v
  a = reshape([2d0, 1d0, -1d0, -3d0, -1d0, 2d0, 1d0, 2d0, 1d0], [3, 3])
  call solve(a, [8d0, -11d0, -3d0], x, ok)
  print '(l2, 3f10.5)', ok, x
  call solve(a * 0, [8d0, -11d0, -3d0], x, ok)
  print *, ok
  sieve = .true.; sieve(1) = .false.
  do i = 2, 10
    if (sieve(i)) sieve(i * i::i) = .false.
  end do
  print '(10i4)', pack([(i, i = 1, 100)], sieve)
  life = 0
  life(1, 2) = 1; life(2, 3) = 1; life(3, 1:3) = 1
  do gen = 1, 4
    nb = 0
    do i = -1, 1
      do j = -1, 1
        if (i /= 0 .or. j /= 0) nb = nb + cshift(cshift(life, i, 1), j, 2)
      end do
    end do
    life = merge(1, 0, nb == 3 .or. (life == 1 .and. nb == 2))
  end do
  do i = 0, 7
    print '(8i1)', life(i, :)
  end do
  do j = -8, 8, 2
    do i = 1, 40
      c = cmplx(-2.2d0 + i * 0.08d0, j * 0.14d0, 8)
      z = 0
      row(i:i) = "#"
      do gen = 1, 60
        z = z * z + c
        if (abs(z) > 2) then
          row(i:i) = "."
          exit
        end if
      end do
    end do
    print '(a)', row
  end do
  y = 1; h = 0.1d0
  do i = 1, 10
    y = rk4(f, y, h)
  end do
  print *, y, exp(1d0) - y < 1d-5
contains
  pure real(8) function f(y)
    real(8), intent(in) :: y
    f = y
  end function
  real(8) function rk4(g, y, h)
    procedure(f) :: g
    real(8), intent(in) :: y, h
    real(8) :: k1, k2, k3, k4
    k1 = g(y); k2 = g(y + h / 2 * k1); k3 = g(y + h / 2 * k2); k4 = g(y + h * k3)
    rk4 = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
  end function
end program
