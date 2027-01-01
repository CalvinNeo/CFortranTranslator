function next_limit(calls) result(bound)
  integer :: calls, bound
  calls = calls + 1
  bound = 3
end function

program test_do_range
  implicit none
  integer :: idx, inner, last, stride, total, calls, next_limit
  total = 0
  do idx = 3, 1, -1
    total = 10 * total + idx
  end do
  print *, total, idx

  last = 3
  total = 0
  do idx = 1, last
    last = 1
    total = 10 * total + idx
  end do
  print *, total, idx

  stride = -2
  total = 0
  do idx = 5, 1, stride
    stride = -1
    total = 10 * total + idx
  end do
  print *, total, idx

  total = 0
  do idx = 1, 3, -1
    total = total + 1
    exit
  end do
  print *, total, idx

  idx = 3
  do idx = 1, idx, 2
    do inner = 2, 1, -1
      total = total + 1
    end do
  end do
  print *, total, idx

  calls = 0
  total = 0
  do idx = 1, next_limit(calls)
    total = total + idx
  end do
  print *, total, calls
end program
