      program legacy
      dimension x(5), mat(2,2)
      real*8 dd
      character*8 nm, ab*3
      logical flag
      parameter (nn = 5, pi = 3.14159)
      data x /1.0, 2*2.5, 2*0.0/, k /7/, mat /1, 2, 3, 4/
      data nm /'old'/, flag /.true./
      external sub
      common_ = 1.0
      dd = 1.5d0
      ab = nm
      write(6, 10) (x(i), i = 1, nn), k
   10 format (1x, 5f6.2, i4)
      do 20 i = 1, nn
         x(i) = x(i) + i
   20 continue
      write(*, *) x
      if (k .gt. 5 .and. .not. .false.) write(*, *) 'big', k, mat, ab, flag
      call sub(x, nn, tot)
      print *, tot, pi, dd
      j = 3
      if (j .eq. 3) then
        j = j + 1
      endif
      goto 40
   30 print *, 'back'
      stop
   40 print *, 'there', j
      go to 30
      end
      subroutine sub(a, n, s)
      dimension a(n)
      s = 0
      do i = 1, n
        s = s + a(i)
      enddo
      return
      end
