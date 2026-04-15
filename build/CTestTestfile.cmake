# CMake generated Testfile for 
# Source directory: /workspaces/String_impl_GTest-cpp
# Build directory: /workspaces/String_impl_GTest-cpp/build
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(StringTests "/workspaces/String_impl_GTest-cpp/build/test_string")
set_tests_properties(StringTests PROPERTIES  _BACKTRACE_TRIPLES "/workspaces/String_impl_GTest-cpp/CMakeLists.txt;29;add_test;/workspaces/String_impl_GTest-cpp/CMakeLists.txt;0;")
subdirs("googletest")
