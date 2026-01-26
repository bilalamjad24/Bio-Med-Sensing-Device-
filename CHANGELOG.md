All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.1] - 2026-01-26
### Added
- CMake Configuration 
- toolchain for STM32F407VE
- Clang Format file for auto formatting on save 
- settings.json for compiler path, function header, formatting
- task.json for automated clean, build and debugging 
- Changelog file to track changes
- CMSIS folder for stm32f4 package
- Linker file for STM32F4 with SRAM length: 128K and Flash : 512K
- startup.c made for defining startup code (systeminit(), reset_handler())
- blinky.c and blinky.h files for basic led function test [PA06] 
- empaty files for sensor and BLE communication added
- doc folder with datasheets and rm of STM32F4
- .gitignore file added
### Changed
- Project description updated for STM32F4 instead of Aurdino Nano 33 BLE Sense

