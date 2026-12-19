# Run fbgaol on one test case: FBGAOL_EXE and CASE_FILE are passed with -D.
execute_process(
  COMMAND ${FBGAOL_EXE}
  INPUT_FILE ${CASE_FILE}
  OUTPUT_VARIABLE out
  ERROR_VARIABLE  err
  RESULT_VARIABLE rc)

if(NOT rc EQUAL 0)
  message(FATAL_ERROR "fbgaol exited with ${rc} on ${CASE_FILE}\n${err}")
endif()
if(err MATCHES "Fortran runtime error" OR out MATCHES "Fortran runtime error")
  message(FATAL_ERROR "Fortran runtime error on ${CASE_FILE}\n${err}")
endif()

