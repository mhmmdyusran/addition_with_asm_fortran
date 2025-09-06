program main_program
  use, intrinsic :: iso_c_binding, only : c_int
  
  implicit none
  
  interface
    function my_sum(a, b) bind(C, name='_my_sum')
      import :: c_int
      integer(c_int), value :: a, b
      integer(c_int) :: my_sum
    end function my_sum
  end interface

  integer(c_int) :: x, y, result

  x = 10
  y = 20
  
  result = my_sum(x, y)
  
  print *, 'The sum is:', result

end program main_program