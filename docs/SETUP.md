# Setup notes

If you already installed `arm-none-eabi-gcc`, configure CMake using the provided toolchain file:

```bash
mkdir build && cd build
cmake -DCMAKE_TOOLCHAIN_FILE=../cmake/toolchain-arm-none-eabi.cmake ..
cmake --build .
```

Optional overrides:
- Change MCU flags: `-DMCU_FLAGS="-mcpu=cortex-m4 -mthumb -mfpu=fpv4-sp-d16 -mfloat-abi=hard"
- Provide a linker script: `-DSTM32_LINKER_SCRIPT=/path/to/STM32F407VG.ld`

Flashing/debugging tools you may want to install on macOS:

```bash
# arm toolchain (if not installed already)
brew tap ArmMbed/homebrew-formulae && brew install arm-none-eabi-gcc

# OpenOCD and stlink
brew install open-ocd stlink
```
