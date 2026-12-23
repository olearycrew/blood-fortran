program formats
  implicit none
  integer :: i, a(5)
  real :: x
  real(8) :: d
  character(20) :: f
  a = [1, 20, 300, 4000, 50000]
  x = 3.14159; d = 2.718281828459045d0
  print '(i5)', a
  print '(3i6)', a
  print '(a, i0, a)', "[", 42, "]"
  print '(i5.3, i3, i2, i0)', 7, -5, 123, -9
  print '(f8.3, f8.0, f0.3, f5.1)', x, x, x, 12345.6
  print '(e12.4, es12.4, en12.3, d12.4)', d * 1000, d * 1000, d * 10000, d
  print '(e10.3e3, es10.2e3, g12.4, g12.4, g12.4)', d, d, 0.01, 123.456, 1e10
  print '(l3, l1, a5, a2, a)', .true., .false., "abc", "wxyz", "end"
  print '(1x, 2(i3, ",", 1x), "done")', 1, 2
  print '(2(i3, 2x), /, "next", 3x, i2)', 1, 2, 3
  print '(5(i0, :, ", "))', a(1:3)
  print '(t5, a, t2, a, tr3, a, tl2, a)', "x", "y", "z", "w"
  print '(sp, i5, f7.2, ss, i5)', 5, 2.5, 5
  print '(b8, o8, z8, b8.8, z4.4)', 10, 64, 255, 5, 48879
  print '(1p, e12.4, f8.2, 0p, f8.2)', 1.5, 1.5, 1.5
  write (*, '(a)', advance='no') "no newline "
  write (*, '(a)') "then newline"
  f = '(a, 2f6.2)'
  print f, "var fmt", 1.0, 2.0
  write (*, 100) 1, 2.5
100 format (i4, f6.2, ' label')
  print '(*(i0, 1x))', a
  print '(i3, (i4, i5))', 1, 2, 3, 4, 5
  print '(f6.2)', 0.5, -0.001, 1e6, 0.0
  print '(g0, 1x, g0, 1x, g0, 1x, g0)', 1, 2.5, "s", .true.
  print '(2f8.3)', (1.0, -2.0)
  print *, 1.0e-3, 100000.0, 1234567.0, 0.1234567, 1.0/0.3
  do i = -3, 9
    write (*, '(i3, g14.5, es11.3)') i, 1.2345 * 10.0**i, 1.2345 * 10.0**i
  end do
  print '(f10.4)', 2.00005, 2.5d0, 0.00005
  print '(f4.1, f4.0, f3.0)', 0.05, 0.5, 1.5
  print '(a)', "abc" // "def", "g"
  print *
  print *, "tail"
end program
