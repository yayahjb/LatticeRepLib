#
#  CMakeLists.txt for BGAOL
#  (Bravais General Analysis of Lattices -- the program formerly known as ITERATE)
#
#  BGAOL.FOR is a single fixed-form Fortran translation unit; it pulls in
#  MKREFL.FOR, near6.for, E3TOG6.FOR, MKGAOL.FOR and NEAR.FOR with INCLUDE,
#  so only BGAOL.FOR is listed as a source and the others are tracked as
#  dependencies.
#
#  Supported Fortran compilers: LLVM flang, Intel ifx, Intel ifort.
#  gfortran >= 10 rejects the Hollerith comparisons in BGAOL.FOR
#  (e.g. IF (LATSYM.EQ.1H;) ), so it is refused unless explicitly allowed.
#
#  Configure and build (any platform, from a shell with FC available):
#      cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
#      cmake --build build
#      ctest --test-dir build
#
#  Select the compiler with FC or -DCMAKE_Fortran_COMPILER=, e.g.
#      FC=flang-new cmake -S . -B build        (LLVM flang)
#      FC=ifx       cmake -S . -B build        (Intel oneAPI)
#
cmake_minimum_required(VERSION 3.24)

project(BGAOL VERSION 1.1 LANGUAGES Fortran)

option(BGAOL_STATIC "Link the Fortran runtime statically where the compiler supports it" OFF)
option(BGAOL_ALLOW_GFORTRAN "Permit gfortran (only older versions can build BGAOL.FOR)" OFF)
option(BGAOL_COMPARE_REFERENCE
       "Also register a test that diffs all testcases against testcases/bgaol_tests_orig" OFF)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
  # Same effect as the Makefile default of FFLAGS = -g -O3
  set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

if(CMAKE_Fortran_COMPILER_ID STREQUAL "GNU" AND NOT BGAOL_ALLOW_GFORTRAN)
  message(FATAL_ERROR
    "gfortran ${CMAKE_Fortran_COMPILER_VERSION} is too strict for BGAOL.FOR "
    "(Hollerith constants compared with CHARACTER). Use LLVM flang or Intel "
    "ifx/ifort, or pass -DBGAOL_ALLOW_GFORTRAN=ON to try anyway.")
endif()

set(BGAOL_MAIN_SOURCE ${CMAKE_CURRENT_SOURCE_DIR}/BGAOL.FOR)

# Files pulled in by INCLUDE "..." -- listed so edits trigger a rebuild.
set(BGAOL_INCLUDED_SOURCES
    MKREFL.FOR
    near6.for
    E3TOG6.FOR
    MKGAOL.FOR
    NEAR.FOR)
list(TRANSFORM BGAOL_INCLUDED_SOURCES PREPEND ${CMAKE_CURRENT_SOURCE_DIR}/)

set_source_files_properties(${BGAOL_MAIN_SOURCE} PROPERTIES
  Fortran_FORMAT FIXED
  OBJECT_DEPENDS "${BGAOL_INCLUDED_SOURCES}")

add_executable(bgaol ${BGAOL_MAIN_SOURCE})

# INCLUDE "file" is searched next to the including file first, but add the
# source dir explicitly for compilers/out-of-tree builds that do not.
target_include_directories(bgaol PRIVATE ${CMAKE_CURRENT_SOURCE_DIR})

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
#  Tests: every testcases/*.in is fed to bgaol on stdin
#  (what testall.csh does, without needing csh).
# ---------------------------------------------------------------------------
include(CTest)

if(BUILD_TESTING)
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

  if(BGAOL_COMPARE_REFERENCE)
    add_test(NAME bgaol_reference_diff
      COMMAND ${CMAKE_COMMAND}
        -DBGAOL_EXE=$<TARGET_FILE:bgaol>
        -DCASE_DIR=${CMAKE_CURRENT_SOURCE_DIR}/testcases
        -DREFERENCE=${CMAKE_CURRENT_SOURCE_DIR}/testcases/bgaol_tests_orig
        -DOUTPUT_DIR=${CMAKE_CURRENT_BINARY_DIR}
        -P ${CMAKE_CURRENT_SOURCE_DIR}/cmake/compare_reference.cmake)
  endif()
endif()

