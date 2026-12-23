! ASCII Mandelbrot set: complex arithmetic and an early loop exit.
program mandelbrot
  implicit none
  character(*), parameter :: shades = ' .:-=+*#%@'
  integer, parameter :: limit = 200
  character(72) :: line
  complex :: c, z
  integer :: row, col, n

  do row = -12, 12
    do col = 1, len(line)
      c = cmplx(-2.2 + 3.2 * (col - 1) / (len(line) - 1), row / 10.0)
      z = 0
      do n = 0, limit - 1
        if (abs(z) > 2) exit
        z = z**2 + c
      end do
      n = 1 + min(n, 9)
      line(col:col) = shades(n:n)
    end do
    print '(a)', trim(line)
  end do
end program
