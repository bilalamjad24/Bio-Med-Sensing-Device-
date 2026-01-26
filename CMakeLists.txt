cmake_minimum_required(VERSION 3.13)
project(BioMedSTM32 C)

set(CMAKE_C_STANDARD 11)

if(NOT CMAKE_TOOLCHAIN_FILE)
  message(FATAL_ERROR "Please specify a CMake toolchain file with -DCMAKE_TOOLCHAIN_FILE=cmake/toolchain-arm-none-eabi.cmake")
endif()

add_subdirectory(src)
