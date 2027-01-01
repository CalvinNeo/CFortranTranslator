program test_array_constructor
  implicit none
  integer :: pair(2) = (/2, 3/)
  integer :: triple(3) = (/4, 5, 6/)
  integer :: single(1)
  integer :: combined(4)
  real :: converted(3) = (/2, 3, 4/)
  real :: mixed(5)
  print *, pair
  print *, triple
  single = (/7/)
  pair = (/8, 9/)
  print *, single
  print *, pair
  combined = (/-1, pair, 3 + 4/)
  print *, combined
  mixed = (/1.5, converted, 5.5/)
  print *, mixed
end program
