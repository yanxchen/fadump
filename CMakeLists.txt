cmake_minimum_required(VERSION 3.15)
project(fadump VERSION 0.1.0 LANGUAGES Fortran)

# Ask for Fortran 2008
set(CMAKE_Fortran_STANDARD 2008)
set(CMAKE_Fortran_STANDARD_REQUIRED ON)
set(CMAKE_Fortran_EXTENSIONS OFF)

add_library(fadump
  src/fadump.f90
  src/fadump_csv.f90
)

# Put .mod files in a known dir
set_target_properties(fadump PROPERTIES
  Fortran_MODULE_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/mod
)

add_executable(fadump_example example/test.f90)
target_link_libraries(fadump_example PRIVATE fadump)
target_include_directories(fadump_example PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/mod)

install(TARGETS fadump
        ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
        RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})

install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/mod/
        DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
        FILES_MATCHING PATTERN "*.mod")

# ---- pkg-config (.pc) generation ----
set(FADUMP_VERSION ${PROJECT_VERSION})

include(GNUInstallDirs)

configure_file(
  ${CMAKE_CURRENT_SOURCE_DIR}/cmake/fadump.pc.in
  ${CMAKE_CURRENT_BINARY_DIR}/fadump.pc
  @ONLY
)

# Install the generated .pc file
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/fadump.pc
        DESTINATION ${CMAKE_INSTALL_LIBDIR}/pkgconfig)
