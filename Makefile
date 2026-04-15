CXX = g++
CXXFLAGS = -std=c++17 -Wall -I. -Igoogletest/googletest -Igoogletest/googletest/include

BUILD_DIR = build

# Main app (NO GTEST)
APP = $(BUILD_DIR)/app
APP_SRCS = main.cpp StringImpl.cpp
APP_OBJS = $(BUILD_DIR)/main.o $(BUILD_DIR)/StringImpl.o

# Test app (USES GTEST)
TEST = $(BUILD_DIR)/test_app
TEST_SRCS = test_string.cpp StringImpl.cpp
TEST_OBJS = $(BUILD_DIR)/test_string.o $(BUILD_DIR)/StringImpl.o

# GTest source (ONLY HERE)
GTEST_SRC = googletest/googletest/src/gtest-all.cc \
            googletest/googletest/src/gtest_main.cc

all: $(APP)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# -------- MAIN APP --------
$(APP): $(BUILD_DIR) $(APP_OBJS)
	$(CXX) $(CXXFLAGS) -o $(APP) $(APP_OBJS)

# -------- TEST APP --------
test: $(TEST)

$(TEST): $(BUILD_DIR) $(TEST_OBJS)
	$(CXX) $(CXXFLAGS) -o $(TEST) $(TEST_OBJS) $(GTEST_SRC) -pthread

# Compile rules
$(BUILD_DIR)/main.o: main.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/StringImpl.o: StringImpl.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(BUILD_DIR)/test_string.o: test_string.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR)

# CXX = g++
# CXXFLAGS = -std=c++17 -Wall -Iinclude

# # Main app
# APP = app
# APP_SRCS = src/main.cpp src/StringImpl.cpp
# APP_OBJS = src/main.o src/StringImpl.o

# # Test app
# TEST = test_app
# TEST_SRCS = tests/test_string.cpp src/StringImpl.cpp
# TEST_OBJS = tests/test_string.o src/StringImpl.o

# # GTest
# GTEST_LIB = -lgtest -lgtest_main -pthread

# all: $(APP)

# # Build main app
# $(APP): $(APP_OBJS)
# 	$(CXX) $(CXXFLAGS) -o $(APP) $(APP_OBJS)

# # Build test app
# test: $(TEST)

# $(TEST): $(TEST_OBJS)
# 	$(CXX) $(CXXFLAGS) -o $(TEST) $(TEST_OBJS) $(GTEST_LIB)

# # Compile rules
# src/%.o: src/%.cpp
# 	$(CXX) $(CXXFLAGS) -c $< -o $@

# tests/%.o: tests/%.cpp
# 	$(CXX) $(CXXFLAGS) -c $< -o $@

# # Clean
# clean:
# 	rm -f src/*.o tests/*.o $(APP) $(TEST)