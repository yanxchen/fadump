program demo_fadump
    use iso_fortran_env, only: real64, int32
    use fadump
    implicit none

    real(real64)    :: x(5) = [1.0_real64, 2.0_real64, 3.0_real64, 4.0_real64, 5.0_real64]
    integer(int32)  :: m(3,4)
    integer :: i, j

    do i = 1, size(m,1)
        do j = 1, size(m,2)
            m(i,j) = 10*i + j
        end do
    end do

    ! 1D -> one value per line (column)
    call dump_csv(x, "x.csv")

    ! 2D -> one line per row (A(1,:) on first line)
    call dump_csv(m, "m.csv")

    ! Custom delimiter (e.g., semicolon)
    call dump_csv(m, "m_semicolon.csv", delim=";")
end program demo_fadump
