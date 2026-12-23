block data init
  common /blk/ i, x(3), s
  character(4) s
  data i /42/, x /1.0, 2.0, 3.0/, s /"blok"/
end block data
module state
  integer :: tab(5), grid(2, 3)
  character(3) :: tag(2)
  data tab /1, 3*7, 5/
  data ((grid(i, j), i = 1, 2), j = 1, 3) /1, 2, 3, 4, 5, 6/
  data tag /"one", "two"/
end module
subroutine count_up(n)
  integer :: n, k
  save
  data k /10/
  k = k + 1
  n = k
end subroutine
subroutine remember(set, v)
  logical :: set
  integer :: v, mem
  save
  if (set) mem = v
  if (.not. set) v = mem
end subroutine
program storage
  use state
  common /blk/ jj, y(3), t
  character(4) t
  common z
  integer :: bits, n, v
  real :: r
  integer(8) :: big
  integer :: half(2)
  real :: a(4), b(2)
  equivalence (r, bits), (big, half(1)), (a(3), b(1))
  enum, bind(c)
    enumerator :: red, green = 5, blue
  end enum
  print *, jj, y, t
  y(2) = 9
  call peek
  r = 1.0
  print *, bits
  bits = 1073741824
  print *, r
  big = 4294967298_8
  print *, half
  a = [1, 2, 3, 4]
  print *, b
  b(2) = 8
  print *, a
  call count_up(n); call count_up(n)
  print *, n
  call remember(.true., 77)
  v = 0
  call remember(.false., v)
  print *, v
  print *, tab, grid, tag
  print *, red, green, blue
  print *, transfer(1.0, 1), transfer([1, 2], [1_8]), transfer("abcd", 1), transfer(1094861636, "    ")
end program
subroutine peek
  common /blk/ i, x(3), s
  character(4) s
  print *, i, x, s
end subroutine
