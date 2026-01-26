file(GLOB_RECURSE SRC_FILES CONFIGURE_DEPENDS
  ${CMAKE_SOURCE_DIR}/src/*.c
  ${CMAKE_SOURCE_DIR}/Startup/*.c
)

list(APPEND SRC_FILES ${CMAKE_SOURCE_DIR}/CMSIS/Device_Stm32f/ST/STM32F4xx/src/system_stm32f4xx.c)

add_executable(firmware.elf ${SRC_FILES})

target_compile_definitions(firmware.elf PRIVATE STM32F407xx)

target_include_directories(firmware.elf PRIVATE
  ${CMAKE_SOURCE_DIR}/include
  ${CMAKE_SOURCE_DIR}/CMSIS/Core
  ${CMAKE_SOURCE_DIR}/CMSIS/Device_Stm32f/ST/STM32F4xx/inc
)

target_link_options(firmware.elf PRIVATE
    -e Reset_Handler
    -Wl,--gc-sections
    -Wl,--print-memory-usage
    -nostartfiles
    -nolibc
)

if(CMAKE_SIZE)
  add_custom_target(size ALL
    COMMAND ${CMAKE_SIZE} $<TARGET_FILE:firmware.elf>
    COMMENT "Firmware size"
  )
endif()

add_custom_target(flash
  COMMAND echo "Flash firmware.elf with ST-Link or OpenOCD"
)
