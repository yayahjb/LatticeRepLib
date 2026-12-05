#!/bin/csh
foreach file (Bgaol Bounds Cmplx  Delone Dists Gen Inverse LM LMP3 \
LMS6   Niggli P3Asym  P3Dists Params Path Perturb Prim S6Refl Sauc Scale \
Sella Super ToB4 ToC3 ToCell ToD13 ToDC ToG6 ToP3 ToRI ToS6 ToS6L \
ToU  ToV7 Volume )
  set mydir = Cmd${file}
  echo $mydir
  pushd $mydir
  rm -rf build
  mkdir build
  cd build
  cmake ..
  make all
  make preinstall
  popd
end
