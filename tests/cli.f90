program cli
  implicit none
  integer :: i, n, s
  character(12) :: a
  do i = 1, command_argument_count()
    call get_command_argument(i, a, n, s)
    print *, i, a, n, s
  end do
  call get_command_argument(9, a, status=s)
  print *, s > 0
  error stop "bad thing"
end program
