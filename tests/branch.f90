program branch
  implicit none
  integer :: i, n
  logical :: p, q
  character(len=5) :: s
  do i = -2, 12
    if (i < 0) then
      print *, i, "neg"
    else if (i == 0) then
      print *, i, "zero"
    elseif (i > 10 .and. mod(i, 2) == 0) then
      print *, i, "big even"
    else
      if (i == 3) print *, "three"
      select case (i)
      case (1)
        print *, "one"
      case (2:4, 7)
        print *, "2-4 or 7"
      case (9:)
        print *, "9 up"
      case default
        print *, "other", i
      end select
    end if
  end do
  p = .true.; q = .false.
  print *, p .and. q, p .or. q, .not. p, p .eqv. q, p .neqv. q, 1 < 2 .and. 2 < 3, .not. q .or. p
  s = "pear"
  select case (s)
  case ("apple")
    print *, "a"
  case ("m":"q")
    print *, "m to q"
  end select
  select case (p)
  case (.false.)
    print *, "no"
  case (.true.)
    print *, "yes"
  end select
  n = 0
10 n = n + 1
  if (n < 5) goto 10
  print *, n
  if (n .ge. 5 .and. n .le. 5) goto 20
  print *, "skipped"
20 continue
  outer: if (n == 5) then
    n = 6
    if (p) exit outer
    n = 7
  end if outer
  print *, n
end program branch
