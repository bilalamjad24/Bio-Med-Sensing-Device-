# Bio-Med Sensing Device - STM32 Project Skeleton

Skeleton for integrating three sensors and a BLE dongle on an STM32F407VET6 board.

Quick setup (when toolchain is installed):

```bash
# create a build directory
mkdir build && cd build

# configure (set CMAKE_TOOLCHAIN_FILE to your arm toolchain file)
cmake -DCMAKE_TOOLCHAIN_FILE=/path/to/your/toolchain.cmake ..

# build
cmake --build .

# clean generated files
cmake --build . --target dist-clean
```

Debugging: use the Cortex-Debug extension with `.vscode/launch.json` (OpenOCD/ST-Link).

When hardware arrives, implement drivers in `src/drivers/` and headers in `include/`.
