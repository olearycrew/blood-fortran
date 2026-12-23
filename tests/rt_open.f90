program p
  print *, "go"
  open(10, file="nope/nope.txt", status="old")
end program
