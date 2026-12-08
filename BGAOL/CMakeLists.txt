#
#  CMakeLists.txt for BGAOL
#  (Bravai General Analysis of Lattices -- the program formerly known as ITERATE)
#
#  Sources (current layout; BGAOL.FOR is the obsolete single-file version
#  and is no longer built):
#
#     bgaol.f90    free-form main program and most routines
#                  (does "use lexorder_mod", so lexorder.f90 must be
#                  compiled first -- CMake works that out from the module
#                  dependency)
#     lexorder.f90 module lexorder_mod, providing lexcmp()
#     MKGAOL.FOR MKREFL.FOR E3TOG6.FOR NEAR.FOR near6.for
#                  fixed-form Fortran 77
#
#  Supported Fortran compilers: LLVM flang, Intel ifx/ifort, and gfortran
#  (for gfortran the legacy-dialect flags below are added automatically).
#
#  Configure and build:
#      cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
#      cmake --build build
#      ctest --test-dir build
#
#  Select the compiler with FC or -DCMAKE_Fortran_COMPILER=, e.g.
#      FC=flang cmake -S . -B build
#      FC=ifx   cmake -S . -B build
#
cmake_minimum_required(VERSION 3.24)

project(BGAOL VERSION 1.1 LANGUAGES Fortran)

option(BGAOL_STATIC "Link the Fortran runtime statically where the compiler supports it" OFF)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  # Same effect as the Makefile default of FFLAGS = -g -O3
  set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

# ---------------------------------------------------------------------------
#  lexorder_mod: built once as a small library so that bgaol and testlex
#  share one compiled copy of the module (no duplicate symbols at link time).
# ---------------------------------------------------------------------------
add_library(bgaol_lexorder STATIC lexorder.f90)
set_target_properties(bgaol_lexorder PROPERTIES
  Fortran_FORMAT FREE
  Fortran_MODULE_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/modules)
target_include_directories(bgaol_lexorder PUBLIC ${CMAKE_CURRENT_BINARY_DIR}/modules)

# ---------------------------------------------------------------------------
#  bgaol
# ---------------------------------------------------------------------------
set(BGAOL_FIXED_SOURCES
    MKGAOL.FOR
    MKREFL.FOR
    E3TOG6.FOR
    NEAR.FOR
    near6.for)

list(TRANSFORM BGAOL_INCLUDED_SOURCES PREPEND ${CMAKE_CURRENT_SOURCE_DIR}/)

set_source_files_properties(${BGAOL_FIXED_SOURCES} PROPERTIES Fortran_FORMAT FIXED)
set_source_files_properties(bgaol.f90 PROPERTIES Fortran_FORMAT FREE)

add_executable(bgaol bgaol.f90 ${BGAOL_FIXED_SOURCES})
target_link_libraries(bgaol PRIVATE bgaol_lexorder)

if(CMAKE_Fortran_COMPILER_ID STREQUAL "GNU")
  # The fixed-form sources use Hollerith constants and mismatched argument
  # types, which gfortran rejects in its default (modern) dialect.
  foreach(tgt bgaol bgaol_lexorder)
    target_compile_options(${tgt} PRIVATE
      -std=legacy -fallow-argument-mismatch -fno-range-check)
  endforeach()
endif()

if(BGAOL_STATIC)
  if(CMAKE_Fortran_COMPILER_ID STREQUAL "IntelLLVM" OR CMAKE_Fortran_COMPILER_ID STREQUAL "Intel")
    if(WIN32)
      target_compile_options(bgaol PRIVATE /libs:static)
    else()
      target_link_options(bgaol PRIVATE -static-intel)
    endif()
  elseif(NOT APPLE)
    target_link_options(bgaol PRIVATE -static)
  endif()
endif()

# ---------------------------------------------------------------------------
#  Install
# ---------------------------------------------------------------------------
include(GNUInstallDirs)
install(TARGETS bgaol RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES README gpl.txt lgpl.txt DESTINATION ${CMAKE_INSTALL_DOCDIR})

# ---------------------------------------------------------------------------
#  Tests
# ---------------------------------------------------------------------------
include(CTest)

if(BUILD_TESTING)
  # lexcmp unit tests
  add_executable(testlex testlex.f90)
  target_link_libraries(testlex PRIVATE bgaol_lexorder)
  if(CMAKE_Fortran_COMPILER_ID STREQUAL "GNU")
    target_compile_options(testlex PRIVATE -std=legacy)
  endif()
  add_test(NAME bgaol_lexcmp COMMAND testlex)
  set_tests_properties(bgaol_lexcmp PROPERTIES PASS_REGULAR_EXPRESSION "ALL TESTS PASSED")

  # Every testcases/*.in is fed to bgaol on stdin (what testall.csh does,
  # without needing csh).  A case passes if bgaol exits normally and
  # reports no Fortran runtime error.

  file(GLOB BGAOL_CASES RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}/testcases
       CONFIGURE_DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/testcases/*.in)
  list(SORT BGAOL_CASES)

  foreach(case_file IN LISTS BGAOL_CASES)
    get_filename_component(case_name ${case_file} NAME_WE)
    add_test(NAME bgaol_${case_name}
      COMMAND ${CMAKE_COMMAND}
        -DBGAOL_EXE=$<TARGET_FILE:bgaol>
        -DCASE_FILE=${CMAKE_CURRENT_SOURCE_DIR}/testcases/${case_file}
        -P ${CMAKE_CURRENT_SOURCE_DIR}/cmake/run_case.cmake)
  endforeach()

  # The input that CmdBgaol sends: an optional "compact" line, then the
  # lattice symbol, the cell, and the errors.  "compact" must switch the
  # output to compact form (far fewer lines), with and without a stray
  # blank line after it.
  set(BGAOL_CELL "P\n10 10 10 90 90 90\n0.2 0.2 0.2 0.3 0.3 0.3\n")
  file(MAKE_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/tests)
  file(WRITE ${CMAKE_CURRENT_BINARY_DIR}/tests/plain.in          "${BGAOL_CELL}")
  file(WRITE ${CMAKE_CURRENT_BINARY_DIR}/tests/compact.in        "compact\n${BGAOL_CELL}")
  file(WRITE ${CMAKE_CURRENT_BINARY_DIR}/tests/compact_blank.in  "compact\n\n${BGAOL_CELL}")

  add_test(NAME bgaol_compact
    COMMAND ${CMAKE_COMMAND}
      -DBGAOL_EXE=$<TARGET_FILE:bgaol>
      -DPLAIN_FILE=${CMAKE_CURRENT_BINARY_DIR}/tests/plain.in
      -DCOMPACT_FILE=${CMAKE_CURRENT_BINARY_DIR}/tests/compact.in
      -DCOMPACT_BLANK_FILE=${CMAKE_CURRENT_BINARY_DIR}/tests/compact_blank.in
      -P ${CMAKE_CURRENT_SOURCE_DIR}/cmake/check_compact.cmake)


endif()
