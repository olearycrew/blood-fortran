program strings
  implicit none
  character(len=10) :: s
  character(len=3) :: t
  character(:), allocatable :: d
  character(len=4) :: w(3)
  character :: c
  integer :: i
  s = "hello"; t = "abcdef"
  print *, s, "|", t, "|", s // t, "|", trim(s) // t, len(s), len_trim(s)
  print *, s(2:4), s(1:1), s(6:), "x"
  s(1:1) = "J"
  s(8:) = "xyz"
  print *, s
  print *, index("banana", "an"), index("banana", "an", back=.true.), scan("hello", "lo"), verify("aab", "a")
  print *, "abc" < "abd", "abc" == "abc  ", "b" > "abc", lge("a", "b"), llt("a", "b")
  print *, ichar("A"), char(66), achar(67), iachar("z"), repeat("-=", 5), adjustl("  hi"), adjustr("hi  "), "|"
  d = "dynamic"
  print *, d, len(d)
  d = d // " string"
  print *, d, len(d)
  w = ["one ", "two ", "tree"]
  print *, w, w(2)(1:2)
  do i = 1, len(d)
    c = d(i:i)
    if (c >= 'a' .and. c <= 'z') d(i:i) = achar(iachar(c) - 32)
  end do
  print *, d
  print *, 'it''s', "say ""hi""", ''
  print *, reverse("Fortran"), len(reverse("abc"))
  print *, "contin&
          &ued", 1, "x", 2
  print *, "a", "b", 1, "c"
  s = "42"
  read (s, *) i
  print *, i + 1
  write (s, '(i5)') i
  print *, s, "|"
  write (d, '(a,i0)') "n=", i
  print *, d, "|"
contains
  function reverse(a) result(r)
    character(*), intent(in) :: a
    character(len(a)) :: r
    integer :: i
    do i = 1, len(a)
      r(i:i) = a(len(a) - i + 1:len(a) - i + 1)
    end do
  end function
end program
