program p
  implicit none
  integer :: u, i, ios
  character(20) :: line
  open(newunit=u, file='flush_test.txt', status='replace')
  write(u, '(a)') 'first', 'second'
  flush(u)
  flush u
  flush(unit=u, iostat=ios)
  print *, ios
  ! Substrings of a literal.
  do i = 1, 3
    print '(a,1x,a)', 'abcdef'(i:i+1), 'xyz'(i:)
  end do
  rewind u
  read(u, '(a)') line
  print '(a)', trim(line)
  close(u, status='delete')
end program
