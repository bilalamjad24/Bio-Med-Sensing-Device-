# Bare metal toolchain for STM32F407VE Cortex-M4F

set(CMAKE_SYSTEM_NAME Generic)
set(CMAKE_SYSTEM_PROCESSOR arm)

# Toolchain prefix
set(TOOLCHAIN_PREFIX /Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi/bin/arm-none-eabi)

set(CMAKE_C_COMPILER   ${TOOLCHAIN_PREFIX}-gcc)
set(CMAKE_CXX_COMPILER ${TOOLCHAIN_PREFIX}-g++)
set(CMAKE_ASM_COMPILER ${TOOLCHAIN_PREFIX}-gcc)

set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

set(MCU_FLAGS "-mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard")

set(CMAKE_C_FLAGS_INIT "${MCU_FLAGS} -ffunction-sections -fdata-sections -Wall -Wextra")
set(CMAKE_C_FLAGS_DEBUG_INIT "-Og -g3")
set(CMAKE_C_FLAGS_RELEASE_INIT "-O2")

set(STM32_LINKER_SCRIPT "${CMAKE_CURRENT_LIST_DIR}/STM32F407VE.ld")

set(CMAKE_EXE_LINKER_FLAGS_INIT
  "${MCU_FLAGS} -T${STM32_LINKER_SCRIPT} \
   -Wl,--gc-sections -Wl,--print-memory-usage \
   -nostartfiles -nolibc"
)

# Newlib headers (optional, remove if unused)
set(NEWLIB_INCLUDE /Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi/include)
include_directories(${NEWLIB_INCLUDE})

# Tools
find_program(ARM_OBJCOPY arm-none-eabi-objcopy PATHS /Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi/bin)
find_program(ARM_SIZE arm-none-eabi-size PATHS /Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi/bin)

set(CMAKE_OBJCOPY ${TOOLCHAIN_PREFIX}-objcopy)
set(CMAKE_OBJDUMP ${TOOLCHAIN_PREFIX}-objdump)
set(CMAKE_SIZE ${TOOLCHAIN_PREFIX}-size)

message(STATUS "Toolchain: ARM GCC")
message(STATUS "MCU flags: ${MCU_FLAGS}")
message(STATUS "Linker script: ${STM32_LINKER_SCRIPT}")
