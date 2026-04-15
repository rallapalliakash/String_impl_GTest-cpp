cmake_minimum_required(VERSION 3.10)
project(StringProject)

set(CMAKE_CXX_STANDARD 17)

# Include directories
include_directories(${PROJECT_SOURCE_DIR})

# Main executable
add_executable(main
    main.cpp
    StringImpl.cpp
)

# Google Test 

# Add googletest (assumes folder name = googletest)
add_subdirectory(googletest)

enable_testing()

add_executable(test_string
    test_string.cpp
    StringImpl.cpp
)

target_link_libraries(test_string gtest gtest_main)

add_test(NAME StringTests COMMAND test_string)