module fadump_csv
    !! CSV backend for fadump
    !!
    !! Supported data types: int32/int64, real32/real64.
    !!
    !! Usage:
    !!   use fadump_csv
    !!   call dump_csv(A, "A.csv")                   ! 1D/2D, integer/real
    !!   call dump_csv(B, "B.csv", delim=";")        ! custom delimiter

    use iso_fortran_env, only: int32, int64, real32, real64
    implicit none
    private

    public :: dump_csv

    interface dump_csv
        module procedure dump_csv_1d_i32
        module procedure dump_csv_2d_i32
        module procedure dump_csv_1d_i64
        module procedure dump_csv_2d_i64
        module procedure dump_csv_1d_r32
        module procedure dump_csv_2d_r32
        module procedure dump_csv_1d_r64
        module procedure dump_csv_2d_r64
    end interface dump_csv

contains

    !-------------------------
    ! Helpers
    !-------------------------
    pure function pick_delim(delim_opt) result(d)
        character(*), intent(in), optional :: delim_opt
        character(len=:), allocatable :: d
        if (present(delim_opt)) then
            d = trim(delim_opt)
        else
            d = ","
        end if
    end function pick_delim

    subroutine open_replace(filename, unit)
        character(*), intent(in) :: filename
        integer :: unit, ios
        open(newunit=unit, file=trim(filename), status="replace", action="write", iostat=ios)
        if (ios /= 0) error stop "[fadump_csv] failed to open file '"//trim(filename)//"' for writing."
    end subroutine open_replace

    !-------------------------
    ! Integer(32)
    !-------------------------
    subroutine dump_csv_1d_i32(a, filename, delim)
        integer(int32), intent(in) :: a(:)
        character(*),   intent(in) :: filename
        character(*),   intent(in), optional :: delim
        integer :: u, i
        call open_replace(filename, u)
        do i = 1, size(a)
            write(u, '(i0)') a(i)
        end do
        close(u)
    end subroutine dump_csv_1d_i32

    subroutine dump_csv_2d_i32(a, filename, delim)
        integer(int32), intent(in) :: a(:,:)
        character(*),   intent(in) :: filename
        character(*),   intent(in), optional :: delim
        integer :: u, i, j, n1, n2
        character(len=:), allocatable :: d
        d = pick_delim(delim)
        call open_replace(filename, u)
        n1 = size(a,1); n2 = size(a,2)
        do i = 1, n1
            if (n2 >= 1) write(u,'(i0)',advance='no') a(i,1)
            do j = 2, n2
                write(u,'(a,i0)',advance='no') d, a(i,j)
            end do
            write(u,*)
        end do
        close(u)
    end subroutine dump_csv_2d_i32

    !-------------------------
    ! Integer(64)
    !-------------------------
    subroutine dump_csv_1d_i64(a, filename, delim)
        integer(int64), intent(in) :: a(:)
        character(*),   intent(in) :: filename
        character(*),   intent(in), optional :: delim
        integer :: u, i
        call open_replace(filename, u)
        do i = 1, size(a)
            write(u, '(i0)') a(i)
        end do
        close(u)
    end subroutine dump_csv_1d_i64

    subroutine dump_csv_2d_i64(a, filename, delim)
        integer(int64), intent(in) :: a(:,:)
        character(*),   intent(in) :: filename
        character(*),   intent(in), optional :: delim
        integer :: u, i, j, n1, n2
        character(len=:), allocatable :: d
        d = pick_delim(delim)
        call open_replace(filename, u)
        n1 = size(a,1); n2 = size(a,2)
        do i = 1, n1
            if (n2 >= 1) write(u,'(i0)',advance='no') a(i,1)
            do j = 2, n2
                write(u,'(a,i0)',advance='no') d, a(i,j)
            end do
            write(u,*)
        end do
        close(u)
    end subroutine dump_csv_2d_i64

    !-------------------------
    ! Real(32)
    !-------------------------
    subroutine dump_csv_1d_r32(a, filename, delim)
        real(real32), intent(in) :: a(:)
        character(*), intent(in) :: filename
        character(*), intent(in), optional :: delim
        integer :: u, i
        call open_replace(filename, u)
        do i = 1, size(a)
            write(u, '(g0)') a(i)
        end do
        close(u)
    end subroutine dump_csv_1d_r32

    subroutine dump_csv_2d_r32(a, filename, delim)
        real(real32), intent(in) :: a(:,:)
        character(*), intent(in) :: filename
        character(*), intent(in), optional :: delim
        integer :: u, i, j, n1, n2
        character(len=:), allocatable :: d
        d = pick_delim(delim)
        call open_replace(filename, u)
        n1 = size(a,1); n2 = size(a,2)
        do i = 1, n1
            if (n2 >= 1) write(u,'(g0)',advance='no') a(i,1)
            do j = 2, n2
                write(u,'(a,g0)',advance='no') d, a(i,j)
            end do
            write(u,*)
        end do
        close(u)
    end subroutine dump_csv_2d_r32

    !-------------------------
    ! Real(64)
    !-------------------------
    subroutine dump_csv_1d_r64(a, filename, delim)
        real(real64), intent(in) :: a(:)
        character(*), intent(in) :: filename
        character(*), intent(in), optional :: delim
        integer :: u, i
        call open_replace(filename, u)
        do i = 1, size(a)
            write(u, '(g0)') a(i)
        end do
        close(u)
    end subroutine dump_csv_1d_r64

    subroutine dump_csv_2d_r64(a, filename, delim)
        real(real64), intent(in) :: a(:,:)
        character(*), intent(in) :: filename
        character(*), intent(in), optional :: delim
        integer :: u, i, j, n1, n2
        character(len=:), allocatable :: d
        d = pick_delim(delim)
        call open_replace(filename, u)
        n1 = size(a,1); n2 = size(a,2)
        do i = 1, n1
            if (n2 >= 1) write(u,'(g0)',advance='no') a(i,1)
            do j = 2, n2
                write(u,'(a,g0)',advance='no') d, a(i,j)
            end do
            write(u,*)
        end do
        close(u)
    end subroutine dump_csv_2d_r64

end module fadump_csv
