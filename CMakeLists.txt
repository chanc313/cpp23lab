cmake_minimum_required(VERSION 3.25)

# macOS 自带的 c++ 是 Apple Clang，缺少部分 C++23 标准库，所以优先找带版本号的 GCC。
# 手动指定了编译器（-DCMAKE_CXX_COMPILER=... 或环境变量 CXX）时，以指定的为准。
if(NOT DEFINED CMAKE_CXX_COMPILER AND NOT DEFINED ENV{CXX})
    find_program(LAB_GCC NAMES g++-16 g++-15 g++-14)
    if(LAB_GCC)
        set(CMAKE_CXX_COMPILER "${LAB_GCC}")
    endif()
endif()

project(cpp23lab LANGUAGES CXX)

if(CMAKE_CXX_COMPILER_ID STREQUAL "AppleClang"
   OR (CMAKE_CXX_COMPILER_ID STREQUAL "GNU" AND CMAKE_CXX_COMPILER_VERSION VERSION_LESS 14))
    message(FATAL_ERROR
        "当前编译器是 ${CMAKE_CXX_COMPILER_ID} ${CMAKE_CXX_COMPILER_VERSION}，需要 GCC 14 或以上。\n"
        "Ubuntu：sudo apt install g++-14；macOS：brew install gcc。装好后删除 build 目录重新配置。")
endif()

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "构建类型" FORCE)
endif()

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)           # 用 -std=c++23，不用 gnu++23
set(CMAKE_CXX_SCAN_FOR_MODULES OFF)     # 学到 Modules 时再打开
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)   # 给 clangd 等编辑器插件用
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")

find_package(Threads REQUIRED)

# examples/ 下每个 .cpp 都是一个独立程序，新增文件不用改这里。
# 目标名由路径得到：examples/span.cpp -> span，examples/01-basics/span.cpp -> 01-basics_span
file(GLOB_RECURSE example_sources CONFIGURE_DEPENDS
     RELATIVE "${CMAKE_SOURCE_DIR}/examples" "${CMAKE_SOURCE_DIR}/examples/*.cpp")

foreach(source IN LISTS example_sources)
    string(REGEX REPLACE "\\.cpp$" "" target "${source}")
    string(REGEX REPLACE "[/ ]" "_" target "${target}")
    add_executable(${target} "examples/${source}")
    target_compile_options(${target} PRIVATE -Wall -Wextra)
    target_link_libraries(${target} PRIVATE Threads::Threads)
endforeach()
