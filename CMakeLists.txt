cmake_minimum_required(VERSION 3.22)
project(TurboModule-Blog LANGUAGES CXX)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

enable_testing()
include("CMake/IncludeGoogleTest.cmake")
include("CMake/IncludeTurboModuleTesting.cmake")
include("CMake/AddTest.cmake")


# Rudely use the dependencies from 'HostApp'.
# Yarn and CocoaPods should be installed first to set up 'HostApp'.

set(EXAMPLE_APP_PATH "${CMAKE_CURRENT_LIST_DIR}/HostApp")

include_turbo_module_testing("${EXAMPLE_APP_PATH}")
add_subdirectory(RTNTestableModule)

