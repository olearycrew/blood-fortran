module consts
  use, intrinsic :: iso_fortran_env, only: dp => real64, int64
  implicit none
  real(dp), parameter :: g = 9.81_dp, table(4) = [1.0_dp, 2.0_dp, 4.0_dp, 8.0_dp]
  integer, parameter :: n = 3, sq = n * n, dims(2) = [n, 2]
  character(*), parameter :: names(3) = ["red  ", "green", "blue "]
  integer(int64) :: total = 0
  type :: cfg
    integer :: a = 5
    real(dp) :: b(2) = [0.5_dp, 0.25_dp]
    character(4) :: tag = "none"
  end type
  type(cfg) :: shared
end module
module work
  use consts
  implicit none
  real(dp), allocatable :: buf(:)
  interface norm
    module procedure norm1, norm_2d
    module procedure normi
  end interface
contains
  subroutine setup(k)
    integer, intent(in) :: k
    if (allocated(buf)) deallocate(buf)
    allocate(buf(k))
    buf = g
    total = total + k
  end subroutine
  function norm1(x) result(r)
    real(dp), intent(in) :: x(:)
    real(dp) :: r
    r = sqrt(sum(x**2))
  end function
  function norm_2d(x) result(r)
    real(dp), intent(in) :: x(:, :)
    real(dp) :: r
    r = maxval(abs(x))
  end function
  integer function normi(x)
    integer, intent(in) :: x
    normi = abs(x)
  end function
end module
module outer
  use work, only: setup, norm, buf, big => total
end module
program modules
  use outer
  use consts, only: names, table, sq, dims, shared, cfg
  implicit none
  type(cfg) :: local
  integer :: i
  call setup(3)
  call setup(4)
  print *, size(buf), buf(1), big
  print *, norm([3d0, 4d0]), norm(reshape([1d0, -7d0, 2d0, 3d0], [2, 2])), norm(-5)
  print *, (names(i), i = 1, 3), table, sq, dims, len(names)
  local%tag = "abcdef"
  shared%b(2) = 1
  print *, local%a, local%b, local%tag, shared%b, shared%tag
  local = cfg(1, tag="x")
  print *, local%a, local%b, local%tag
end program
