#line "/home/yayahjb/yayahjb_latticereplib_17Dec26/LatticeRepLib/FBGAOL/lexorder.f90" 10
      module lexorder_mod
      implicit none
      private
      public :: lexcmp

      contains

      pure logical function isdig(c)
      integer, intent(in) :: c
      isdig =(c >= 48 .and. c <= 57)
      end function isdig

      pure integer function fold(c, dofold)
      integer, intent(in) :: c
      logical, intent(in) :: dofold
      fold = c
      if(dofold) then
      if (c >= 97 .and. c <= 122) fold = c - 32
      end if
      end function fold



      pure integer function lexcmp(a, b, natural, nocase) result(r)
      character(len=*), intent(in)         :: a, b
      logical,        intent(in), optional :: natural, nocase
      integer :: i, j, la, lb, ca, cb, k
      integer :: si, sj, ei, ej, ni, nj
      logical :: nat, dofold

      nat  = .false.
      dofold = .false.
      if(present(natural)) nat   = natural
      if(present(nocase)) dofold = nocase

      r = 0
      la = len_trim(a)
      lb = len_trim(b)
      i = 1
      j = 1

      do
      if (i > la .or. j > lb) exit

      ca = iachar(a(i:i))
      cb = iachar(b(j:j))

      if (nat .and. isdig(ca) .and. isdig(cb)) then

        si = i
        do
          if (si > la) exit
          if (a(si:si) /= '0') exit
          si = si + 1
        end do
        ei = si
        do
          if (ei > la) exit
          if (.not. isdig(iachar(a(ei:ei)))) exit
          ei = ei + 1
        end do

        sj = j
        do
          if (sj > lb) exit
          if (b(sj:sj) /= '0') exit
          sj = sj + 1
        end do
        ej = sj
        do
          if (ej > lb) exit
          if (.not. isdig(iachar(b(ej:ej)))) exit
          ej = ej + 1
        end do

        ni = ei - si
        nj = ej - sj
        if (ni /= nj) then
          if (ni < nj) then
            r = -1
          else
            r = 1
          end if
          return
        end if
        do k = 0, ni - 1
          ca = iachar(a(si+k:si+k))
          cb = iachar(b(sj+k:sj+k))
          if (ca /= cb) then
            if (ca < cb) then
              r = -1
            else
              r = 1
            end if
            return
          end if
        end do
        i = ei
        j = ej
      else
        ca = fold(ca, dofold)
        cb = fold(cb, dofold)
        if (ca /= cb) then
          if (ca < cb) then
            r = -1
          else
            r = 1
          end if
          return
        end if
        i = i + 1
        j = j + 1
      end if
      end do


      if(i <= la) then
      r = 1
      else if(j <= lb) then
      r = -1
      else
      r = 0
      end if
      end function lexcmp

      end module lexorder_mod
