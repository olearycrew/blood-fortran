! Counts words on standard input with a linked list, most frequent first.
!   build/bfc examples/wordcount.f90 -o wc && ./wc < README.md
program wordcount
  implicit none
  type :: node
    character(:), allocatable :: word
    integer :: count = 1
    type(node), pointer :: next => null()
  end type
  type(node), pointer :: head => null(), p, best
  character(1000) :: line
  integer :: ios, i, first, k

  do
    read(*, '(a)', iostat=ios) line
    if (ios /= 0) exit
    first = 0
    do i = 1, len_trim(line) + 1
      if (is_letter(line(i:i))) then
        if (first == 0) first = i
      else if (first > 0) then
        call add(lower(line(first:i-1)))
        first = 0
      end if
    end do
  end do

  do k = 1, 10
    nullify(best)
    p => head
    do while (associated(p))
      if (.not. associated(best)) then
        best => p
      else if (p%count > best%count .or. (p%count == best%count .and. p%word < best%word)) then
        best => p
      end if
      p => p%next
    end do
    if (.not. associated(best)) exit
    if (best%count == 0) exit
    print '(i5, 1x, a)', best%count, best%word
    best%count = 0
  end do
contains
  pure logical function is_letter(c)
    character, intent(in) :: c
    is_letter = (c >= 'a' .and. c <= 'z') .or. (c >= 'A' .and. c <= 'Z')
  end function
  pure function lower(s) result(r)
    character(*), intent(in) :: s
    character(len(s)) :: r
    integer :: i
    r = s
    do i = 1, len(s)
      if (s(i:i) >= 'A' .and. s(i:i) <= 'Z') r(i:i) = achar(iachar(s(i:i)) + 32)
    end do
  end function
  subroutine add(w)
    character(*), intent(in) :: w
    type(node), pointer :: q
    q => head
    do while (associated(q))
      if (q%word == w) then
        q%count = q%count + 1
        return
      end if
      q => q%next
    end do
    allocate(q)
    q%word = w
    q%next => head
    head => q
  end subroutine
end program
