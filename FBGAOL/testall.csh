#!/bin/csh
set rundate=FBGAOL_tests_`date "+%m%d%H%M%Y.%S"`
echo "Test of FBGAOL " > ${rundate}_cur
foreach file (*.in)
  echo $file >> ${rundate}_cur
  ../fbgaol < $file >> ${rundate}_cur
end
diff -bu ${rundate}_cur fbgaol_tests_orig > fbgaol_tests.diff
cat fbgaol_tests.diff
