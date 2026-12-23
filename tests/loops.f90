program loops
  implicit none
  integer :: i, j, k, n
  integer(8) :: f
  integer(1) :: b
  real :: x
  n = 0
  do i = 1, 10, 3
    n = n + i
  end do
  print *, i, n
  do i = 5, 1
    print *, "never"
  end do
  print *, i
  do i = 5, 1, -2
    print *, i
  end do
  outer: do i = 1, 5
    inner: do j = 1, 5
      if (j == 3) cycle outer
      if (i == 4) exit outer
      print *, i, j
    end do inner
  end do outer
  print *, i, j
  k = 100
  do while (k > 1)
    if (mod(k, 2) == 0) then
      k = k / 2
    else
      k = 3 * k + 1
    end if
    n = n + 1
  end do
  print *, k, n
  do
    n = n - 7
    if (n < 0) exit
    if (n > 20) cycle
    print *, "n", n
  end do
  f = 1
  do i = 1, 20
    f = f * i
  end do
  print *, f
  n = 5
  do i = 1, n
    n = 2
  end do
  print *, i, n
  do 30 i = 1, 3
    do 30 j = 1, 2
30  print *, "shared", i, j
  do b = 120, 126
  end do
  print *, b
  k = 0
  do i = huge(1) - 3, huge(1) - 1
    k = k + 1
  end do
  print *, k
  x = 0
  do concurrent (i = 1:10, mod(i, 2) == 0)
    x = max(x, real(i))
  end do
  print *, x
end program
