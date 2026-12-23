program arith
  implicit none
  integer :: i, j, k
  integer(1) :: b
  integer(2) :: h
  integer(8) :: l
  real :: x, y
  double precision :: d
  complex :: c
  complex(8) :: z
  integer, parameter :: big = huge(1)
  i = 7; j = -2
  print *, i + j, i - j, i * j, i / j, mod(i, j), modulo(i, j), i ** 3, 2 ** (-1), (-1) ** (-3)
  k = -7 / 2
  print *, k, -7 / 2 * 2, -2 ** 2, 2 ** 3 ** 2, 10 - 3 - 2, 100 / 10 / 5
  b = 100_1; h = 30000_2; l = 9000000000_8
  print *, b, h, l, big, huge(l), tiny(1.0), huge(1.0), epsilon(1d0)
  x = 1.0 / 3.0; y = 2
  d = 1d0 / 3d0
  print *, x, y, d, x * y, x ** 2, y ** 0.5, d ** 3, 2.0 ** (-2)
  print *, real(i) / 2, i / 2.0, int(3.99), int(-3.99), nint(2.5), nint(-2.5), nint(3.49), floor(-1.5), ceiling(-1.5), aint(2.7), anint(2.7)
  print *, abs(-3), abs(-3.5), sign(3, -1), sign(2.5, -0.0), max(1, 5, 3), min(2.0, 1.0), dim(5, 3), dim(3, 5)
  print *, sqrt(2.0), sqrt(2d0), exp(1.0), log(10.0), log10(1000.0), sin(1.0), cos(1.0), tan(1.0)
  print *, asin(0.5), acos(0.5), atan(1.0), atan2(1.0, -1.0), sinh(1.0), cosh(1.0), tanh(0.5)
  c = (1.0, 2.0); z = cmplx(3.0d0, -1.0d0, 8)
  print *, c, z, c * c, c / (0.0, 1.0), conjg(c), abs(c), real(c), aimag(c), c ** 2, z + 1
  print *, sqrt(c), exp(z), c == (1.0, 2.0), c /= (1.0, 2.0)
  print *, iand(12, 10), ior(12, 10), ieor(12, 10), not(0), ishft(1, 4), ishft(256, -4), btest(5, 2), ibset(0, 3), ibclr(15, 0)
  print *, real(1, 8), dble(x) == real(x, 8), int(2.0**31, 8), 1e10, 1e-10, 1.5e20, 123456.789, 0.1, 0.0, -0.0
  print *, 1d100, 1d-100, 123456789012d0, 0.1d0, 12345678.0, 0.01, 99999.99, 1e5, 1e7, 1e8, 1e9, 1e15, 1e16
  print *, selected_int_kind(9), selected_int_kind(18), selected_real_kind(15), kind(1), kind(1.0), kind(1d0), kind(.true.), digits(1.0)
  print *, gamma(5.0), erf(0.5d0), hypot(3.0, 4.0), mod(5.5, 2.0), mod(-5.5, 2.0), modulo(-5.5, 2.0), mod(-5, 3), modulo(-5, 3)
  print *, int(z'FF'), int(b'1010'), int(o'17'), merge(1, 2, .true.), merge("ab", "cd", .false.)
end program
