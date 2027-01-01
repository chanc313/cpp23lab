cmake_minimum_required(VERSION 3.25)
project(cpp23lab LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)           # 禁用用 gnu++23
set(CMAKE_CXX_SCAN_FOR_MODULES OFF)     #  Modules 
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)   # 编辑器插件
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")

find_package(Threads REQUIRED)


file(GLOB_RECURSE example_sources CONFIGURE_DEPENDS
     RELATIVE "${CMAKE_SOURCE_DIR}/examples" "${CMAKE_SOURCE_DIR}/examples/*.cpp")

foreach(source IN LISTS example_sources)
    string(REGEX REPLACE "\\.cpp$" "" target "${source}")
    string(REGEX REPLACE "[/ ]" "_" target "${target}")
    add_executable(${target} "examples/${source}")
    target_compile_options(${target} PRIVATE -Wall -Wextra)
    target_link_libraries(${target} PRIVATE Threads::Threads)
endforeach()
