program bits
  implicit none
  integer :: i, n
  real :: x
  real(8) :: d
  integer :: a(4) = [10, 20, 30, 40], b(4), m(3, 3)
  logical :: ok
  character(20) :: s
  intrinsic :: sin, sqrt
  i = 1234567
  print *, ibits(i, 4, 8), ishftc(1, -1), ishftc(3, 30), popcnt(255), leadz(1), trailz(8), dprod(1.5, 2.0)
  n = 0
  call mvbits(i, 0, 5, n, 10)
  print *, n
  x = 10.5; d = -0.15625d0
  print *, exponent(x), fraction(x), scale(x, 3), set_exponent(x, 1), spacing(x), rrspacing(x), nearest(x, 1.0), nearest(x, -1.0)
  print *, exponent(d), fraction(d), spacing(d), exponent(0.0), spacing(0.0)
  print *, iabs(-4), amax1(1.0, 2.5), alog10(100.0), dsqrt(2d0), ifix(3.7), dfloat(3), dcmplx(1d0, 2d0), amod(5.5, 2.0)
  print *, pack(a, a > 15, [1, 2, 3, 4]), apply(sin, 1.0), apply(sqrt, 4.0)
  forall (i = 1:3, a(i) > 10) a(i + 1) = a(i) + 1
  print *, a
  forall (i = 1:3)
    forall (n = 1:3, n /= i) m(i, n) = i * 10 + n
    m(i, i) = 0
  end forall
  print *, m
  b = [4, 3, 2, 1]
  where (a > 10)
    where (b > 2)
      b = 0
    elsewhere
      b = b + 100
    end where
  elsewhere
    b = -1
  end where
  print *, b
  inquire (file="no_such_file", exist=ok)
  print *, ok
  open (20, file="tmp_inq.txt")
  inquire (file="tmp_inq.txt", exist=ok); print *, ok
  inquire (unit=20, opened=ok); print *, ok
  close (20, status="delete")
  inquire (file="tmp_inq.txt", exist=ok); print *, ok
  inquire (unit=20, opened=ok); print *, ok
  open (21, status="scratch")
  write (21, *) 5
  rewind (21)
  read (21, *) n
  print *, n
  x = 1.0; x = x / 0.0
  write (s, '(f0.1, f3.0, f8.2)') x, -x, x
  print *, s, x
  print '(-1p, f8.4)', 25.0
contains
  real function apply(f, x)
    real, external :: f
    real, intent(in) :: x
    apply = f(x)
  end function
end program
