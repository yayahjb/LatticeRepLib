#line "/home/yayahjb/yayahjb_latticereplib_17Dec26/LatticeRepLib/FBGAOL/MKGAOL.FOR" 59
      BLOCK DATA PRJS
      real*8 prj(36,25), prjperp(36,25)
      real*8 prjhat(36,15)
      integer ms(36,18)
      common /projectors/ prj,prjperp,prjhat,ms





      data (prj(i,1),i=1,36) / .5D0,.5D0,0.D0,0.D0,0.D0,0.D0, .5D0,.5D0,&
     &0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0&
     &,1.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,1.D0,0.D0, 0.D0,0.D0,0.D0,0.D&
     &0,0.D0,1.D0/




       data (prjhat(i,1),i=1,36) / .5D0,.5D0,0.D0,0.D0,0.D0,0.D0, .5D0,.&
     &5D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,&
     &0.D0,.5D0,.5D0,0.D0, 0.D0,0.D0,0.D0,.5D0,.5D0,0.D0, 0.D0,0.D0,0.D0&
     &,0.D0,0.D0,1.D0/




      data (prjperp(i,1),i=1,36) / .5D0,-.5D0,0.D0,0.D0,0.D0,0.D0, -.5D0&
     &, .5D0,0.D0,0.D0,0.D0,0.D0, 0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0, &
     &0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0, 0.&
     &D0,0.D0,0.D0,0.D0,0.D0/






      data (prj(i,2),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,.5D0,&
     &.5D0,0.D0,0.D0,0.D0, 0.D0,.5D0,.5D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0&
     &,1.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,1.D0,0.D0, 0.D0,0.D0,0.D0,0.D&
     &0,0.D0,1.D0/




      data (prjhat(i,2),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,.5&
     &D0,.5D0,0.D0,0.D0,0.D0, 0.D0,.5D0,.5D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0&
     &.D0,1.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,.5D0,.5D0, 0.D0,0.D0,0.D0,&
     &0.D0,.5D0,.5D0/




      data (prjperp(i,2),i=1,36) / 0.D0, 0.D0, 0.D0,0.D0,0.D0,0.D0, 0.D0&
     &, .5D0,-.5D0,0.D0,0.D0,0.D0, 0.D0,-.5D0, .5D0,0.D0,0.D0,0.D0, 0.D0&
     &, 0.D0, 0.D0,0.D0,0.D0,0.D0, 0.D0, 0.D0, 0.D0,0.D0,0.D0,0.D0, 0.D0&
     &, 0.D0, 0.D0,0.D0,0.D0,0.D0/





      data (prj(i,3),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,1.D0,&
     &0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0&
     &,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,1.D0,0.D0, 0.D0,0.D0,0.D0,0.D&
     &0,0.D0,1.D0/




      data (prjhat(i,3),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,1.&
     &D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0&
     &.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,&
     &0.D0,0.D0,0.D0/




      data (prjperp(i,3),i=1,36) / 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0&
     &.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,&
     &0.D0,1.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0&
     &,0.D0,0.D0,0.D0/






      data (prj(i,4),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,1.D0,&
     &0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0&
     &,1.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D&
     &0,0.D0,1.D0/




      data (prjhat(i,4),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,1.&
     &D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0&
     &.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,&
     &0.D0,0.D0,0.D0/




      data (prjperp(i,4),i=1,36) / 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0&
     &.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,&
     &0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,1.D0,0.D0, 0.D0,0.D0,0.D0&
     &,0.D0,0.D0,0.D0/





      data (prj(i,5),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,1.D0,&
     &0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0&
     &,1.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,1.D0,0.D0, 0.D0,0.D0,0.D0,0.D&
     &0,0.D0,0.D0/




      data (prjhat(i,5),i=1,36) / 1.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,1.&
     &D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,1.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0&
     &.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,&
     &0.D0,0.D0,0.D0/




      data (prjperp(i,5),i=1,36) / 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0&
     &.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,&
     &0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0,0.D0,0.D0,0.D0, 0.D0,0.D0,0.D0&
     &,0.D0,0.D0,1.D0/





      data (prj(i,6),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0,&
     & .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0,&
     & 0.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/




      data (prjhat(i,6),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.&
     &D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.&
     &D0, 0.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, .2&
     &D0, .4D0, 0.D0, 0.D0, 0.D0, 0.D0, .4D0, .8D0/




      data (prjperp(i,6),i=1,36) / 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, .5D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, -.5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/





      data (prj(i,7),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0,&
     & .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0,&
     & 0.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/




      data (prjhat(i,7),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.&
     &D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.&
     &D0, 0.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, .2&
     &D0, .4D0, 0.D0, 0.D0, 0.D0, 0.D0, .4D0, .8D0/




      data (prjperp(i,7),i=1,36) / 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, .5D0, 0.D0,-.5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0,-.5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/






      data (prj(i,8),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0,&
     & .5D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, -.5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D&
     &0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/




      data (prjperp(i,8),i=1,36) / 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/





      data (prj(i,9),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, 0.D0,&
     & 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0,&
     & 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, .5D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/




      data (prjhat(i,9),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, 0.&
     &D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.&
     &D0, 0.D0, 0.D0, 0.D0, .2D0, 0.D0, .4D0, .5D0, 0.D0, 0.D0, 0.D0, .5&
     &D0, 0.D0, 0.D0, 0.D0, 0.D0, .4D0, 0.D0, .8D0/




      data (prjperp(i,9),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0,-.5D0, 0.D0, 0&
     &.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, &
     &.5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/






      data (prj(i,10),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, 0.D0&
     &, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, .5D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/





      data (prjhat(i,10),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, 0&
     &.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0, 0.D0, 0.D0, .2D0, 0.D0, .4D0, .5D0, 0.D0, 0.D0, 0.D0, .&
     &5D0, 0.D0, 0.D0, 0.D0, 0.D0, .4D0, 0.D0, .8D0/




      data (prjperp(i,10),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0,-.5D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0,&
     & .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/






      data (prj(i,11),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D0, 0.D&
     &0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D&
     &0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, .5&
     &D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/




      data (prjperp(i,11),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, &
     &.5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/






      data (prj(i,12),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0&
     &, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0&
     &, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/




      data (prjhat(i,12),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0&
     &.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0, 0.D0, 0.D0, .2D0, .4D0, 0.D0, 0.D0, 0.D0, 0.D0, .4D0, .&
     &8D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/




      data (prjperp(i,12),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0,-.5D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/






      data (prj(i,13),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0&
     &, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0&
     &, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/




      data (prjhat(i,13),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0&
     &.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0&
     &.D0, 0.D0, 0.D0, 0.D0, .2D0, .4D0, 0.D0, 0.D0, 0.D0, 0.D0, .4D0, .&
     &8D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/




      data (prjperp(i,13),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0,-.5D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/






      data (prj(i,14),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D&
     &0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D&
     &0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D&
     &0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/




      data (prjperp(i,14),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/





      data (prj(i,15),i=1,36) / .8D0,-.2D0, 0.D0,-.2D0,-.2D0,-.2D0, -.2D&
     &0, .8D0, 0.D0,-.2D0,-.2D0,-.2D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D&
     &0, -.2D0,-.2D0, 0.D0, .8D0,-.2D0,-.2D0, -.2D0,-.2D0, 0.D0,-.2D0, .&
     &8D0,-.2D0, -.2D0,-.2D0, 0.D0,-.2D0,-.2D0, .8D0/




      data (prjhat(i,15),i=1,36) / .55D0, .05D0, 0.D0, .05D0,-.45D0,-.2D&
     &0, .05D0, .55D0, 0.D0,-.45D0, .05D0,-.2D0, 0.D0, 0.D0, 1.D0, 0.D0,&
     & 0.D0, 0.D0, .05D0,-.45D0, 0.D0, .55D0, .05D0,-.2D0,-.45D0, .05D0,&
     & 0.D0, .05D0, .55D0,-.2D0, -.2D0, -.2D0, 0.D0, -.2D0, -.2D0, .8D0/




      data (prjperp(i,15),i=1,36) / .2D0, .2D0, 0.D0, .2D0, .2D0, .2D0, &
     &.2D0, .2D0, 0.D0, .2D0, .2D0, .2D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, .2D0, .2D0, 0.D0, .2D0, .2D0, .2D0, .2D0, .2D0, 0.D0, .2D0, &
     &.2D0, .2D0, .2D0, .2D0, 0.D0, .2D0, .2D0, .2D0/






      data (prj(i,16),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/




      data (prjperp(i,16),i=1,36) / 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/






      data (prj(i,17),i=1,36) / 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/




      data (prjperp(i,17),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/





      data (prj(i,18),i=1,36) / 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0/




      data (prjperp(i,18),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/






      data (prj(i,19),i=1,36) / 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0&
     &, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, .5D0/




      data (prjperp(i,19),i=1,36) / 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, .5D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0,&
     & 0.D0, 0.D0, -.5D0, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0&
     &, .5D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D0, .5D0/





      data (prj(i,20),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, 0.D0&
     &, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, .5D0, .5D0, 0.D0, 0.D0, 0.D0, .5D0&
     &, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, .5D0/




      data (prjperp(i,20),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, -.5D0, -.5D0, 0.D0, 0.D0, 0.D&
     &0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D0, .5D0/






      data (prj(i,21),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0&
     &, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.D0, 0.D0, .5D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, .5D0&
     &, 0.D0, .5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/




      data (prjperp(i,21),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, .5D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D&
     &0, .5D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0/






       data (prj(i,22),i=1,36) / 0.3333333333D0, 0.3333333333D0,0.333333&
     &3333D0, 0.D0, 0.D0, 0.D0, 0.3333333333D0, 0.3333333333D0,0.3333333&
     &333D0, 0.D0, 0.D0, 0.D0, 0.3333333333D0, 0.3333333333D0,0.33333333&
     &33D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, &
     &0.D0, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 1.D0/







       data (prjperp(i,22),i=1,36) / 0.6666666667D0,-0.3333333333D0,-0.3&
     &333333333D0, 0.D0, 0.D0, 0.D0, -0.3333333333D0, 0.6666666667D0,-0.&
     &3333333333D0, 0.D0, 0.D0, 0.D0, -0.3333333333D0,-0.3333333333D0, 0&
     &.6666666667D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D&
     &0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D&
     &0, 0.D0/






       data (prj(i,23),i=1,36) / 0.6666666667D0, 0.D0, 0.D0, 0.D0,-0.333&
     &3333333D0,-0.3333333333D0, 0.D0, .5D0, 0.D0, -.5D0, 0.D0, 0.D0, 0.&
     &D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D0, .5D0, 0.D0, 0&
     &.D0, -0.3333333333D0, 0.D0, 0.D0, 0.D0, 0.6666666667D0,-0.33333333&
     &33D0, -0.3333333333D0, 0.D0, 0.D0, 0.D0, -0.3333333333D0, 0.666666&
     &6667D0/








       data (prjperp(i,23),i=1,36) / 0.3333333333D0, 0.D0, 0.D0, 0.D0, 0&
     &.3333333333D0, 0.3333333333D0, 0.D0, .5D0, 0.D0, .5D0, 0.D0, 0.D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0, .5D0, 0.D0,&
     & 0.D0, 0.3333333333D0, 0.D0, 0.D0, 0.D0, 0.3333333333D0, 0.3333333&
     &333D0, 0.3333333333D0, 0.D0, 0.D0, 0.D0, 0.3333333333D0, 0.3333333&
     &333D0/









       data (prj(i,24),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, -.5D0, 0.D0, 0.&
     &D0, 0.6666666667D0, 0.D0, -0.3333333333D0, 0.D0, -0.3333333333D0, &
     &0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0,-0.3333333333D0, 0.D0, 0.&
     &6666666667D0, 0.D0, -0.3333333333D0, -.5D0, 0.D0, 0.D0, 0.D0, .5D0&
     &, 0.D0, 0.D0, -0.3333333333D0, 0.D0, -0.3333333333D0, 0.D0, 0.6666&
     &666667D0/








       data (prjperp(i,24),i=1,36) / .5D0, 0.D0, 0.D0, 0.D0, .5D0, 0.D0,&
     & 0.D0, 0.3333333333D0, 0.D0, 0.3333333333D0, 0.D0, 0.3333333333D0,&
     & 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.3333333333D0, 0.D0, 0&
     &.3333333333D0, 0.D0, 0.3333333333D0, .5D0, 0.D0, 0.D0, 0.D0, .5D0,&
     & 0.D0, 0.D0, 0.3333333333D0, 0.D0, 0.3333333333D0, 0.D0, 0.3333333&
     &333D0/









       data (prj(i,25),i=1,36) / 0.5D0, 0.D0, 0.D0, 0.D0, 0.D0, -0.5D0, &
     &0.D0, 0.6666666667D0, 0.D0, -0.3333333333D0, -0.3333333333D0, 0.D0&
     &, 0.D0, 0.D0, 1.D0, 0.D0, 0.D0, 0.D0, 0.D0, -0.3333333333D0, 0.D0,&
     & 0.6666666667D0, -0.3333333333D0, 0.D0, 0.D0, -0.3333333333D0, 0.D&
     &0, -0.3333333333D0, 0.6666666667D0, 0.D0, -0.5D0, 0.D0, 0.D0, 0.D0&
     &, 0.D0, 0.5D0/







       data (prjperp(i,25),i=1,36) / 0.5D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.5D&
     &0, 0.D0, 0.3333333333D0, 0.D0, 0.3333333333D0, 0.3333333333D0, 0.D&
     &0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.D0, 0.3333333333D0, 0.D0,&
     & 0.3333333333D0, 0.3333333333D0, 0.D0, 0.D0, 0.3333333333D0, 0.D0,&
     & 0.3333333333D0, 0.3333333333D0, 0.D0, 0.5D0, 0.D0, 0.D0, 0.D0, 0.&
     &D0, 0.5D0/
#line 653
      DATA (MS(I,1), I=1,36) / 0,1,0,0,0,0, 1,0,0,0,0,0, 0,0,1,0,0,0, 0,&
     &0,0,0,1,0, 0,0,0,1,0,0, 0,0,0,0,0,1/







      DATA (MS(I,2), I=1,36) / 1,0,0,0,0,0, 0,0,1,0,0,0, 0,1,0,0,0,0, 0,&
     &0,0,1,0,0, 0,0,0,0,0,1, 0,0,0,0,1,0/







      DATA (MS(I,3),I=1,36) / 1,0,0,0,0,0, 0,1,0,0,0,0, 0,0,1,0,0,0, 0,0&
     &,0,1,0,0, 0,0,0,0,-1,0, 0,0,0,0,0,-1/







      DATA (MS(I,4),I=1,36) / 1,0,0,0,0,0, 0,1,0,0,0,0, 0,0,1,0,0,0, 0,0&
     &,0,-1,0,0, 0,0,0,0,1,0, 0,0,0,0,0,-1/







      DATA (MS(I,5),I=1,36) / 1,0,0,0,0,0, 0,1,0,0,0,0, 0,0,1,0,0,0, 0,0&
     &,0,-1,0,0, 0,0,0,0,-1,0, 0,0,0,0,0,1/







      DATA (MS(I,6),I=1,36) / 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, &
     &1,-1, 0, 0, 0,-2, 0, 1, 0, 0, 0, 0, 0, 0,-1, 1, 0, 0, 0, 0, 0,-1/







      DATA (MS(I,7),I=1,36) / 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, &
     &1,-1, 0, 0, 0, 2, 0,-1, 0, 0, 0, 0, 0, 0,-1, 1, 0, 0, 0, 0, 0, 1/







      DATA (MS(I,8),I=1,36) / 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, &
     &1, 1, 0, 0, 0, 2, 0, 1, 0, 0, 0, 0, 0, 0,-1,-1, 0, 0, 0, 0, 0,-1/







      DATA (MS(I,9),I=1,36) / 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, &
     &1, 0,-1, 0, 0, 0, 0,-1, 0, 1,-2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0,-1/







      DATA (MS(I,10),I=1,36) / 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0,&
     & 1, 0,-1, 0, 0, 0, 0,-1, 0, 1, 2, 0, 0, 0,-1, 0, 0, 0, 0, 0, 0, 1/







      DATA (MS(I,11),I=1,36) / 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0,&
     & 1, 0, 1, 0, 0, 0, 0,-1, 0,-1, 2, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0,-1/







      DATA (MS(I,12),I=1,36) / 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0,-1, 0, 0,&
     & 1, 0, 0, 0, 0, 0, 0,-1, 1, 0, 0, 0, 0, 0,-1, 0,-2, 0, 0, 0, 0, 1/







      DATA (MS(I,13),I=1,36) / 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0,-1, 0, 0,&
     & 1, 0, 0, 0, 0, 0, 0,-1, 1, 0, 0, 0, 0, 0, 1, 0, 2, 0, 0, 0, 0,-1/







      DATA (MS(I,14),I=1,36) / 1, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 1, 0, 0,&
     & 1, 0, 0, 0, 0, 0, 0,-1,-1, 0, 0, 0, 0, 0,-1, 0, 2, 0, 0, 0, 0, 1/







      DATA (MS(I,15),I=1,36) / 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 1,&
     & 1, 1, 1, 1, 0,-2, 0,-1, 0,-1,-2, 0, 0, 0,-1,-1, 0, 0, 0, 0, 0, 1/







      DATA (MS(I,16), I=1,36) / 0,0,1,0,0,0, 1,0,0,0,0,0, 0,1,0,0,0,0, 0&
     &,0,0,0,0,1, 0,0,0,1,0,0, 0,0,0,0,1,0/







      DATA (MS(I,17), I=1,36) / 0,1,0,0,0,0, 0,0,1,0,0,0, 1,0,0,0,0,0, 0&
     &,0,0,0,1,0, 0,0,0,0,0,1, 0,0,0,1,0,0/







      DATA (MS(I,18), I=1,36) / 0,0,1,0,0,0, 0,1,0,0,0,0, 1,0,0,0,0,0, 0&
     &,0,0,0,0,1, 0,0,0,0,1,0, 0,0,0,1,0,0/






      END

      Block Data histogram
      integer ihist(22,36)
      common /hist/ihist
      data ihist/792*0/
      end








      SUBROUTINE MKGAOL(MXTREE,TREE,NVMAX,V,NV,GRED,GE,RATIO, VDIST,IVB,&
     &TEST)

      implicit none
      integer mxswtc, mxtree, nvmax, nv
      real*8 ratio
      PARAMETER (MXSWTC=3)
      CHARACTER *6 TEST
      real*8 TREE(MXTREE), V(6,NVMAX), GRED(6), GE(6)
      real*8 VDIST(NVMAX)
      real*8 NEWGE(6)
      real*8 VT(6),VTRED(6)
      real*8 dmin, gerr, grmin
      real*8 XDOTVN, NCDIST
      integer IVB(NVMAX)
      integer i, nv1, nexamined, id
      integer nearst_N
      real*8 SEEDS(6,15)
      real*8 SEEDDIST(15)
      LOGICAL GOODSEED(15)
      LOGICAL NEARRED,NEAR2RED,NRED
      real*8 dred

      real*8 prj(36,25), prjperp(36,25)
      real*8 prjhat(36,15)
      integer ms(36,18)
      common /projectors/ prj,prjperp,prjhat,ms







      IF (TEST .NE. 'MKGAOL') THEN
         WRITE (*,*) '; TEST WAS WRONG IN MKGAOL'
         STOP
      ENDIF
#line 878
      call GENSEEDS(GRED,GE,SEEDS,SEEDDIST, GOODSEED, PRJ, PRJPERP)


      do i=1,MXTREE
        Tree(i) = 0
      enddo

      NV = 0
      gerr = DSQRT(XDOTVN(6,GRED,GRED))*RATIO
      DMIN = min(0.05,0.1*DSQRT(XDOTVN(6,GRED,GRED))*RATIO)
      grmin = gred(1)**2+gred(2)**2+gred(3)**2
      if (DMIN.GT.999999999.9989D0) THEN
        WRITE (*,'(a,G13.3)') '; DMIN IN MKGOAL ',DMIN
      else
        WRITE (*,'(a,F13.3)') '; DMIN IN MKGOAL ',DMIN
      endif


      NV = NV+1

      CALL BLDTRE_N (.FALSE., MXTREE,6, GRED,NV*16,TREE,'BLDTRE_N')
      CALL CPYVN(6,GRED,V(1,NV))
      nexamined = NV
      IVB(NV) = 0
      VDIST(NV) = 0.D0








      do i = 1,15
        if (GOODSEED(i)) then




          NV1 = NV + 1
          IF (NEARST_N(.FALSE.,MXTREE,6,SEEDS(1,i),DMIN,TREE,NV1,ID, 'NE&
     &ARST_N') .EQ. 0) THEN
            NV = NV + 1
            CALL BLDTRE_N (.FALSE., MXTREE,6, SEEDS(1,i), NV*16+i,TREE,'&
     &BLDTRE_N')
            CALL CPYVN(6,SEEDS(1,i),V(1,NV))
            IVB(NV) = 1
            VDIST(NV) = SEEDDIST(i)
            if (VDIST(NV).LT.1.D-4) VDIST(NV) = 0.D0


          ENDIF
          call imv6(SEEDS(1,i),MS(1,i),vt)
          NV1 = NV+1
          NRED=NEARRED(vt,1.0D-6,'NEARRED')
          if (NRED) THEN
          VDIST(NV1) = NCDIST(vt,GRED)
          if (VDIST(NV1).LT.gerr .and. NEARST_N(.false.,MXTREE,6,VT,DMIN&
     &,TREE,NV1,ID, 'NEARST_N') .EQ. 0) THEN

            NV = NV+1
            CALL BLDTRE_N (.FALSE.,MXTREE,6,VT,NV*16+i,TREE,'BLDTRE_N')
            CALL CPYVN(6,VT,V(1,NV))
            IVB(NV) = 1
            if (VDIST(NV).LT.1.D-4) VDIST(NV) = 0.D0


          ENDIF
          ELSE
          NRED=NEAR2RED(vt,gerr,vtred,dred,'NEAR2RED')
          VDIST(NV1) = NCDIST(vtred,GRED)
          if (VDIST(NV1).LT.gerr .and. NEARST_N(.false.,MXTREE,6,vtred,D&
     &MIN,TREE,NV1,ID, 'NEARST_N') .EQ. 0) THEN

            NV = NV+1
            CALL BLDTRE_N(.FALSE.,MXTREE,6,vtred, NV*16+i,TREE,'BLDTRE_N&
     &')
            CALL CPYVN(6,vtred,V(1,NV))
            IVB(NV) = 1
            if (VDIST(NV).LT.1.D-4) VDIST(NV) = 0.D0


          ENDIF
          ENDIF


        endif
      enddo

      DO I = 1,6
        NEWGE(I) = max(GE(I),DMIN)
      enddo





1000  nexamined = nexamined+1
      if (nexamined .gt. NV .OR. NV.GT.NVMAX-31) THEN
         WRITE (*,*) ';  NV IN MKREFL ',NV
         return
      ENDIF
      if (ivb(nexamined).gt.10) go to 1000

      DO I = 1,6
        NEWGE(I) = max(GE(I)/(1.414D0**IVB(nexamined)),DMIN)
      ENDDO

      gerr = DSQRT(XDOTVN(6,NEWGE,NEWGE))



      call GENSEEDS(V(1,nexamined),NEWGE,SEEDS,SEEDDIST, GOODSEED, PRJ, &
     &PRJPERP)









      do i = 1,15
        if (GOODSEED(i) .and. SEEDS(1,i)**2+ SEEDS(2,i)**2+ SEEDS(3,i)**&
     &2.lt. 10.0D0*grmin) then

          NV1 = NV + 1
          IF (NEARST_N(.false.,MXTREE,6,SEEDS(1,i),DMIN*(1.85D0**IVB(nex&
     &amined)),TREE,NV1,ID, 'NEARST_N') .EQ. 0) THEN

            NV = NV + 1
            CALL BLDTRE_N (.FALSE., MXTREE,6, SEEDS(1,i), NV*16+i,TREE,'&
     &BLDTRE_N')
            CALL CPYVN(6,SEEDS(1,i),V(1,NV))
            IVB(NV) = IVB(nexamined)+1
            VDIST(NV) = dsqrt(SEEDDIST(i)**2+ VDIST(nexamined)**2)

            if (VDIST(NV).LT.1.D-4) VDIST(NV) = 0.D0


          ENDIF
          call imv6(SEEDS(1,i),MS(1,i),vt)
          NV1 = NV+1
          NRED=NEARRED(vt,1.0D-6,'NEARRED')
          if (NRED) THEN
          VDIST(NV1) = NCDIST(vt,GRED)
          if (VDIST(NV1).LT.gerr .and. NEARST_N(.false.,MXTREE,6,VT,DMIN&
     &*(1.85D0**IVB(nexamined)),TREE,NV1,ID, 'NEARST_N') .EQ. 0) THEN


            NV = NV+1
            CALL BLDTRE_N (.FALSE.,MXTREE,6,VT, NV*16+i,TREE,'BLDTRE_N')

            CALL CPYVN(6,VT,V(1,NV))
            IVB(NV) = IVB(nexamined)+1
            if (VDIST(NV).LT.1.D-4) VDIST(NV) = 0.D0


          ENDIF
          ELSE
          NRED=NEAR2RED(vt,gerr,vtred,dred,'NEAR2RED')
          VDIST(NV1) = NCDIST(vtred,GRED)
          if (VDIST(NV1).LT.gerr .and. NEARST_N(.false.,MXTREE,6,vtred,D&
     &MIN*(1.85D0**IVB(nexamined)),TREE,NV1,ID, 'NEARST_N') .EQ. 0) THEN


            NV = NV+1
            CALL BLDTRE_N (.FALSE.,MXTREE,6,vtred, NV*16+i,TREE,'BLDTRE_&
     &N')
            CALL CPYVN(6,vtred,V(1,NV))
            IVB(NV) = 1
            if (VDIST(NV).LT.1.D-4) VDIST(NV) = 0.D0


          ENDIF
          ENDIF


        endif
      enddo
      go to 1000
      end

      SUBROUTINE MKPERP( PRJ, PRJPERP)
      implicit none
      real*8 PRJ(36),PRJPERP(36)
      integer i
      do i = 1,36
        PRJPERP(i) = - PRJ(i)
      enddo
      do i = 1,36,7
        PRJPERP(i) = 1.D0+PRJPERP(i)
      enddo


      RETURN
      END

      SUBROUTINE PRINTG6(TEXT,VECTOR)
      implicit none
      character*(*) TEXT
      real*8 VECTOR(6)

      WRITE(*,'(2H; ,A,1x,6F9.2)')TEXT,VECTOR

      RETURN
      END


      SUBROUTINE GENSEEDS( GVEC, GE, SEEDS, SEEDDIST, GOODSEED, PRJ, PRJ&
     &PERP)









      implicit none
      real*8 GVEC(6), GE(6)
      real*8 PRJ(36,25),PRJPERP(36,25)
      real*8 SEEDS(6,15), SEEDDIST(15)
      logical GOODSEED(15)

      real*8 vtemp(6)
      real*8 boundary67
      real*8 boundary9A
      real*8 boundaryCD
      real*8 a,dred
      integer i, ip
      real*8 anorm, gerr
      logical NEARRED,NEAR2RED
      real*8 cprj(36,25), cprjperp(36,25), cprjhat(36,15)
      integer cms(36,18)
      common /projectors/ cprj,cprjperp,cprjhat,cms









      gerr= anorm(6,GE)

      call rmv6( GVEC, PRJPERP(1,19), vtemp )
      boundary67 = anorm(6,vtemp)
      call rmv6( GVEC, PRJPERP(1,20), vtemp )
      boundary9A = anorm(6,vtemp)
      call rmv6( GVEC, PRJPERP(1,21), vtemp )
      boundaryCD = anorm(6,vtemp)



      do ip=1,15
        call rmv6( GVEC, PRJ(1,ip), SEEDS(1,ip))
        call rmv6( GVEC, PRJPERP(1,ip), vtemp )




        a = anorm(6,vtemp)
        if (((GVEC(4)-1.d-6*sqrt(GVEC(2)*GVEC(3)))*(GVEC(5)-1.d-6*sqrt(G&
     &VEC(1)*GVEC(2)))*(GVEC(6)-1.d-6*sqrt(GVEC(1)*GVEC(3))) .le. 0.D0.a&
     &nd.(ip.eq. 6.or. ip.eq. 7.or. ip.eq. 9.or. ip.eq. 10.or. ip.eq. 12&
     &.or. ip.eq. 13)) .or.((GVEC(4)-1.d-6*sqrt(GVEC(2)*GVEC(3)))*(GVEC(&
     &5)-1.d-6*sqrt(GVEC(1)*GVEC(3)))*(GVEC(6)-1.d-6*sqrt(GVEC(1)*GVEC(3&
     &))) .gt. 0.D0.and.(ip.eq. 8.or. ip.eq. 11.or. ip.eq. 14. or. ip.eq&
     &. 15))) then







            if ( ip .eq. 6 .or. ip .eq. 7 .or. ip .eq. 8 ) then
              call rmv6( GVEC, PRJ(1,16), SEEDS(1,ip) )
              call rmv6( GVEC, PRJPERP(1,16), vtemp )
            endif
            if ( ip .ge. 9 .and. ip .le. 14) then
              call rmv6( GVEC, PRJ(1,17), SEEDS(1,ip) )
              call rmv6( GVEC, PRJPERP(1,17), vtemp )
            endif
            if ( ip .eq. 15) then
              call rmv6( GVEC, PRJ(1,18), SEEDS(1,ip) )
              call rmv6( GVEC, PRJPERP(1,18), vtemp )
            endif
            a = anorm(6,vtemp)
        endif
        if ( ip .eq.  6 .and. GVEC(5) .le. GVEC(6) .and. GVEC(5) .gt. 0.&
     &D0) then
           a = boundary67
        elseif ( ip .eq.  7 .and. GVEC(5) .ge. GVEC(6) .and. GVEC(6) .gt&
     &. 0.D0) then
           a = boundary67
        elseif ( ip .eq.  9 .and. GVEC(4) .le. GVEC(6) .and. GVEC(4) .gt&
     &. 0.D0) then
           a = boundary9A
        elseif ( ip .eq. 10 .and. GVEC(4) .ge. GVEC(6) .and. GVEC(6) .gt&
     &. 0.D0) then
           a = boundary9A
        elseif ( ip .eq. 12 .and. GVEC(4) .le. GVEC(5) .and. GVEC(4) .gt&
     &. 0.D0) then
           a = boundaryCD
        elseif ( ip .eq. 13 .and. GVEC(4) .ge. GVEC(5) .and. GVEC(5) .gt&
     &. 0.D0) then
           a = boundaryCD
        endif




        SEEDDIST(ip) = a
        GOODSEED(ip) = NEARRED(SEEDS(1,ip),1.0D-6,'NEARRED')



        if (.NOT.GOODSEED(ip) .AND. ip.ge.3 .AND. ip.le.5) then
          call imv6(SEEDS(1,ip),CMS(1,ip),vtemp)
          GOODSEED(ip) = NEARRED(vtemp,1.0D-6,'NEARRED')
        endif
        if (.NOT.GOODSEED(ip)) then
          GOODSEED(ip) = NEAR2RED(SEEDS(1,ip),gerr, vtemp,dred,'NEAR2RED&
     &')
          call CPYVN(6,vtemp,SEEDS(1,ip))
        endif

        do i = 1,6
          if (abs(GVEC(i)-SEEDS(i,ip)) .gt. 3.5D0*GE(i)) GOODSEED(ip) = &
     &.false.
        enddo


      enddo

      return
      end






      SUBROUTINE BDCOORD(GVEC,XS,YS)
      implicit none
      real*8 sqrt2, sqrt5
      real*8 XS(6),YS(6)
      real*8 GVEC(6)



      sqrt2 = SQRT(2.D0)
      sqrt5 = SQRT(5.D0)
      XS(1) = (GVEC(2) - GVEC(1))/sqrt2
      XS(2) = (GVEC(3) - GVEC(2))/sqrt2
      XS(3) = (GVEC(2) - ABS(GVEC(4)))/sqrt2
      XS(4) = (GVEC(1) - ABS(GVEC(5)))/sqrt2
      XS(5) = (GVEC(1) - ABS(GVEC(6)))/sqrt2
      XS(6) = (GVEC(1)+GVEC(2) + GVEC(4) + GVEC(5) + GVEC(6))/sqrt5

      YS(1) = (ABS(GVEC(4)) - ABS(GVEC(5)))/sqrt2
      YS(2) = (ABS(GVEC(5)) - ABS(GVEC(6)))/sqrt2
      YS(3) = (GVEC(5) - ABS(GVEC(6)/2.D0))/sqrt2
      YS(4) = (GVEC(4) - ABS(GVEC(6)/2.D0))/sqrt2
      YS(5) = (GVEC(4) - ABS(GVEC(5)/2.D0))/sqrt2
      YS(6) = (GVEC(2) - GVEC(1) + GVEC(4) - GVEC(5)) /2.D0

      END




      subroutine bdmaps(gvec,vecs, dists, pgs, mpgs)

      implicit none

      real*8 prj(36,25), prjperp(36,25)
      real*8 prjhat(36,15)
      integer ms(36,18)
      common /projectors/ prj,prjperp,prjhat,ms

      integer ii, jj
      real*8 xtemp

      real*8 gvec(6), vecs(6,24), dists(24,15)
      real*8 pgs(6,24,15),mpgs(6,24,15)








      do ii = 1, 24
        call cpyvn(6,gvec,vecs(1,ii))
        if (ii.ge.7.and.ii.le.18) vecs(6,ii) = -vecs(6,ii)

        if ((ii.ge.7.and.ii.le.12) .or.(ii.ge.19)) vecs(5,ii) = -vecs(5,&
     &ii)

        if (ii.ge.13) vecs(4,ii) = -vecs(4,ii)

        jj = mod(ii-1,6)
        if (jj.eq.2.or.jj.eq.3) then
          xtemp = vecs(1,ii)
          vecs(1,ii) = vecs(2,ii)
          vecs(2,ii) = xtemp
          xtemp = vecs(4,ii)
          vecs(4,ii) = vecs(5,ii)
          vecs(5,ii) = xtemp
        endif
        if (jj.eq.1.or.jj.ge.4) then
          xtemp = vecs(2,ii)
          vecs(2,ii) = vecs(3,ii)
          vecs(3,ii) = xtemp
          xtemp = vecs(5,ii)
          vecs(5,ii) = vecs(6,ii)
          vecs(6,ii) = xtemp
        endif
        if (jj.eq.4) then
          xtemp = vecs(1,ii)
          vecs(1,ii) = vecs(2,ii)
          vecs(2,ii) = xtemp
          xtemp = vecs(4,ii)
          vecs(4,ii) = vecs(5,ii)
          vecs(5,ii) = xtemp
        endif
        if (jj.eq.3.or.jj.eq.5) then
          xtemp = vecs(2,ii)
          vecs(2,ii) = vecs(3,ii)
          vecs(3,ii) = xtemp
          xtemp = vecs(5,ii)
          vecs(5,ii) = vecs(6,ii)
          vecs(6,ii) = xtemp
        endif
        dists(ii,1) = dabs(vecs(2,ii)-vecs(1,ii))/dsqrt(2.D0)

        dists(ii,2) = dabs(vecs(3,ii)-vecs(2,ii))/dsqrt(2.D0)

        dists(ii,3) = dabs(vecs(4,ii))
        dists(ii,4) = dabs(vecs(5,ii))
        dists(ii,5) = dabs(vecs(6,ii))
        dists(ii,6) = dabs(vecs(2,ii)-vecs(4,ii))/dsqrt(2.D0)

        dists(ii,7) = dabs(vecs(2,ii)-vecs(4,ii))/dsqrt(2.D0)

        dists(ii,8) = dabs(vecs(2,ii)+vecs(4,ii))/dsqrt(2.D0)

        dists(ii,9) = dabs(vecs(1,ii)-vecs(5,ii))/dsqrt(2.D0)

        dists(ii,10) = dabs(vecs(1,ii)-vecs(5,ii))/dsqrt(2.D0)

        dists(ii,11) = dabs(vecs(1,ii)+vecs(5,ii))/dsqrt(2.D0)

        dists(ii,12) = dabs(vecs(1,ii)-vecs(6,ii))/dsqrt(2.D0)

        dists(ii,13) = dabs(vecs(1,ii)-vecs(6,ii))/dsqrt(2.D0)

        dists(ii,14) = dabs(vecs(1,ii)+vecs(6,ii))/dsqrt(2.D0)

        dists(ii,15) = dabs(vecs(1,ii)+vecs(2,ii)+vecs(4,ii) +vecs(5,ii)&
     &+vecs(6,ii))/dsqrt(5.D0)

        do jj = 1,15
          call rmv6(vecs(1,ii), PRJ(1,jj), pgs(1,ii,jj))

        call imv6(pgs(1,ii,jj), MS(1,jj),mpgs(1,ii,jj))

        enddo
      enddo

      return
      end
#line 1397
      subroutine bdfmaps(vecs, dists, pgs, mpgs, nmpgs)


      implicit none

      real*8 prj(36,25), prjperp(36,25)
      real*8 prjhat(36,15)
      integer ms(36,18)
      common /projectors/ prj,prjperp,prjhat,ms

      integer ii, jj
      real*8 xtemp

      real*8 vecs(6,24), dists(24,5)
      real*8 pgs(6,24,5),mpgs(6,24,6)
      integer nmpgs(5)
      real*8 pgtemp(6)

      do ii = 1, 24
        dists(ii,4) = dsqrt((vecs(1,ii)-vecs(6,ii))**2+(vecs(2,ii)-vecs(&
     &4,ii))**2)/ dsqrt(2.D0)

        dists(ii,5) = dsqrt((vecs(1,ii)-vecs(5,ii))**2+(vecs(2,ii)-vecs(&
     &4,ii))**2)/ dsqrt(2.D0)

        dists(ii,1) = dsqrt( 2.D0*(vecs(6,ii)+vecs(5,ii)+vecs(1,ii))**2+&
     &3.D0*(vecs(4,ii)+vecs(2,ii))**2)/dsqrt(6.D0)


        dists(ii,2) = dsqrt( 2.D0*(vecs(6,ii)+vecs(4,ii)+vecs(2,ii))**2+&
     &3.D0*(vecs(5,ii)+vecs(1,ii))**2)/dsqrt(6.D0)


        dists(ii,3) = dsqrt( 2.D0*(vecs(5,ii)+vecs(4,ii)+vecs(2,ii))**2+&
     &3.D0*(vecs(6,ii)+vecs(1,ii))**2)/dsqrt(6.D0)







        do jj = 1,3
          call rmv6(vecs(1,ii), PRJ(1,22+jj), pgs(1,ii,jj))

          call imv6(pgs(1,ii,jj), MS(1,jj*3+5),mpgs(1,ii,jj))

        enddo
        call rmv6(vecs(1,ii),PRJ(1,6),pgtemp)
        call rmv6(pgtemp,PRJ(1,12),pgs(1,ii,4))
        call rmv6(pgtemp,PRJ(1,9),pgs(1,ii,5))
        call imv6(pgs(1,ii,4), MS(1,12),mpgs(1,ii,4))

        call imv6(pgs(1,ii,5), MS(1,6),mpgs(1,ii,5))

        call imv6(pgs(1,ii,5), MS(1,9),mpgs(1,ii,6))






      enddo
      nmpgs(1) = 1
      nmpgs(2) = 1
      nmpgs(3) = 1
      nmpgs(4) = 1
      nmpgs(5) = 2
      return
      end






      real*8 function g123dist(v1,v2)
      implicit none
      real*8 v1(6),v2(6),vtemp(6)
      real*8 g456dist
      integer i
      common/xdebug/xdebug
      logical xdebug
      do i = 1,6
        vtemp(i) = v2(i)
      enddo

      g123dist = g456dist(v1,vtemp)

      vtemp(1)=v2(2)
      vtemp(2)=v2(1)
      vtemp(4)=v2(5)
      vtemp(5)=v2(4)
      g123dist = min(g123dist,g456dist(v1,vtemp))

      vtemp(2)=v2(3)
      vtemp(3)=v2(1)
      vtemp(5)=v2(6)
      vtemp(6)=v2(4)
      g123dist = min(g123dist,g456dist(v1,vtemp))

      vtemp(1)=v2(3)
      vtemp(2)=v2(2)
      vtemp(4)=v2(6)
      vtemp(5)=v2(5)
      g123dist = min(g123dist,g456dist(v1,vtemp))

      vtemp(3)=v2(2)
      vtemp(2)=v2(1)
      vtemp(6)=v2(5)
      vtemp(5)=v2(4)
      g123dist = min(g123dist,g456dist(v1,vtemp))

      vtemp(1)=v2(1)
      vtemp(2)=v2(3)
      vtemp(4)=v2(4)
      vtemp(5)=v2(6)
      g123dist = min(g123dist,g456dist(v1,vtemp))
      return
      end






      real*8 function g456dist(v1,v2)
      implicit none
      real*8 v1(6),v2(6),vtemp
      real*8 xdot
      common/xdebug/xdebug
      logical xdebug

      integer ii

      xdot = 0.D0

      do ii = 1, 6
        vtemp = v1(ii)-v2(ii)
        xdot = xdot+vtemp*vtemp
      enddo
      g456dist = sqrt(xdot+4.D0*min(0.D0, v1(4)*v2(4)+v1(5)*v2(5), v1(4)&
     &*v2(4)+v1(6)*v2(6), v1(5)*v2(5)+v1(6)*v2(6)))







      end






      REAL*8 FUNCTION NCDIST(gv1,gv2)
      implicit none
      real*8 gv1(6), gv2(6)
      real*8 FOLDMDIST
      real*8 NCEDIST
      real*8 g456dist
      common/xdebug/xdebug
      logical xdebug
      real*8 prj(36,25), prjperp(36,25)
      real*8 prjhat(36,15)
      integer ms(36,18)
      common /projectors/ prj,prjperp,prjhat,ms





      NCDIST = NCEDIST(gv1,gv2)
      return
      end





      REAL*8 FUNCTION NCEDIST(gvec1,gvec2)
      implicit none

      real*8 gvec1(6), vecs1(6,24), dists1(24,15)
      real*8 pgs1(6,24,15),mpgs1(6,24,15)
      real*8 fdists1(24,5),fdists2(24,5)
      real*8 fpgs1(6,24,5),fpgs2(6,24,5)
      real*8 fmpgs1(6,24,6), fmpgs2(6,24,6)
      integer nmpgs(5)
      real*8 gvec2(6), vecs2(6,24), dists2(24,15)
      real*8 pgs2(6,24,15),mpgs2(6,24,15)
      real*8 g123dist, g456dist
      real*8 dpg1pg2
      integer jx1, jx2, ix2, jo1, jo2, kx1, kx2
      integer jord(15), jord2(15)
      integer i1,i2,j1,j2
      common/xdebug/xdebug
      logical xdebug
      data jord/1,2,9,10,11,6,7,8,12,13,14,3,4,5,15/
      data jord2/1,2,11,10,9,8,7,6,14,13,12,3,4,5,15/

      call bdmaps(gvec1,vecs1,dists1,pgs1,mpgs1)
      call bdfmaps(vecs1,fdists1,fpgs1,fmpgs1,nmpgs)
      call bdmaps(gvec2,vecs2,dists2,pgs2,mpgs2)
      call bdfmaps(vecs2,fdists2,fpgs2,fmpgs2,nmpgs)

      NCEDIST = g123dist(gvec1,gvec2)

      do i1 = 1,24
      do ix2 = 1,24
      i2 = mod(i1+ix2-2,24)+1
      do jx1 = 1,15
      j1 = jord(jx1)
      if (dists1(i1,j1).lt.NCEDIST) then
        jx2 = jx1
        j2 = jord2(jx2)
        if (j1.eq.j2) then
          if(dists1(i1,j1)+dists2(i2,j2) .lt.NCEDIST) then

          dpg1pg2 = min( g456dist(pgs1(1,i1,j1),pgs2(1,i2,j2)), g456dist&
     &(pgs1(1,i1,j1),mpgs2(1,i2,j2)), g456dist(mpgs1(1,i1,j1),pgs2(1,i2,&
     &j2)), g456dist(mpgs1(1,i1,j1),mpgs2(1,i2,j2)))


          NCEDIST = min(NCEDIST, dsqrt((dists1(i1,j1)+dists2(i2,j2))**2+&
     & dpg1pg2**2))

          endif
        else
          if (dists1(i1,j1)+dists2(i2,j1) .lt.NCEDIST) then

          dpg1pg2 = g456dist(pgs1(1,i1,j1),pgs2(1,i2,j1))

          NCEDIST = min(NCEDIST, dsqrt((dists1(i1,j1)+dists2(i2,j1))**2+&
     & dpg1pg2**2))

          endif
          if (dists1(i1,j1)+dists2(i2,j2) .lt.NCEDIST) then

          dpg1pg2 = g456dist(pgs1(1,i1,j1),mpgs2(1,i2,j2))

          NCEDIST = min(NCEDIST, dsqrt((dists1(i1,j1)+dists2(i2,j2))**2+&
     & dpg1pg2**2))

          endif
        endif
      endif
      enddo

      if (fdists1(i1,5)+fdists2(i2,5).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,5)+fdists2(i2,5))**2+ g&
     &456dist(fpgs1(1,i1,5),fpgs2(1,i2,5))**2))

      endif
      if (fdists1(i1,5)+fdists2(i2,1).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,5)+fdists2(i2,1))**2+ g&
     &456dist(fpgs1(1,i1,5),fmpgs2(1,i2,1))**2))

      endif
      if (fdists1(i1,5)+fdists2(i2,2).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,5)+fdists2(i2,2))**2+ g&
     &456dist(fpgs1(1,i1,5),fmpgs2(1,i2,2))**2))

      endif
      if (fdists1(i1,1)+fdists2(i2,5).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,1)+fdists2(i2,5))**2+ g&
     &456dist(fmpgs1(1,i1,1),fpgs2(1,i2,5))**2))

      endif
      if (fdists1(i1,2)+fdists2(i2,5).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,2)+fdists2(i2,5))**2+ g&
     &456dist(fmpgs1(1,i1,2),fpgs2(1,i2,5))**2))

      endif

      if (fdists1(i1,4)+fdists2(i2,4).lt.NCEDIST) then
        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,4)+fdists2(i2,4))**2+ g&
     &456dist(fpgs1(1,i1,4),fpgs2(1,i2,4))**2))

      endif
      if (fdists1(i1,4)+fdists2(i2,3).lt.NCEDIST) then
        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,4)+fdists2(i2,3))**2+ g&
     &456dist(fpgs1(1,i1,4),fmpgs2(1,i2,3))**2))

      endif
      if (fdists1(i1,3)+fdists2(i2,4).lt.NCEDIST) then
        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,3)+fdists2(i2,4))**2+ g&
     &456dist(fmpgs1(1,i1,3),fpgs2(1,i2,4))**2))

      endif

      if (fdists1(i1,1)+fdists2(i2,1).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,1)+fdists2(i2,1))**2+ g&
     &456dist(fpgs1(1,i1,1),fpgs2(1,i2,1))**2))

      endif
      if (fdists1(i1,1)+fdists2(i2,5).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,1)+fdists2(i2,5))**2+ g&
     &456dist(fpgs1(1,i1,1),fmpgs2(1,i2,5))**2))

      endif
      if (fdists1(i1,5)+fdists2(i2,1).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,5)+fdists2(i2,1))**2+ g&
     &456dist(fmpgs1(1,i1,5),fpgs2(1,i2,1))**2))

      endif

      if (fdists1(i1,2)+fdists2(i2,2).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,2)+fdists2(i2,2))**2+ g&
     &456dist(fpgs1(1,i1,2),fpgs2(1,i2,2))**2))

      endif
      if (fdists1(i1,2)+fdists2(i2,5).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,2)+fdists2(i2,5))**2+ g&
     &456dist(fpgs1(1,i1,2),fmpgs2(1,i2,6))**2))

      endif
      if (fdists1(i1,5)+fdists2(i2,2).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,5)+fdists2(i2,2))**2+ g&
     &456dist(fmpgs1(1,i1,6),fpgs2(1,i2,2))**2))

      endif

      if (fdists1(i1,3)+fdists2(i2,3).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,3)+fdists2(i2,3))**2+ g&
     &456dist(fpgs1(1,i1,3),fpgs2(1,i2,3))**2))

      endif
      if (fdists1(i1,3)+fdists2(i2,4).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,3)+fdists2(i2,4))**2+ g&
     &456dist(fpgs1(1,i1,3),fmpgs2(1,i2,4))**2))

      endif
      if (fdists1(i1,4)+fdists2(i2,3).lt.NCEDIST) then





        NCEDIST = min(NCEDIST, dsqrt((fdists1(i1,4)+fdists2(i2,3))**2+ g&
     &456dist(fmpgs1(1,i1,4),fpgs2(1,i2,3))**2))

      endif
      enddo
      enddo
      return
      end
