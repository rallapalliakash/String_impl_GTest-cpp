#include "StringImpl.h"
#include <gtest/gtest.h>

TEST(StringTest, DefaultConstructor) {
    String s;
    EXPECT_STREQ(s.c_str(), "");
    EXPECT_EQ(s.size(), 0);
}

TEST(StringTest, ParameterizedConstructor) {
    String s("Rallapalli");
    EXPECT_STREQ(s.c_str(), "Rallapalli");
    EXPECT_EQ(s.size(), 10);
}

TEST(StringTest, CopyConstructor) {
    String s1("Rallapalli");
    String s2 = s1;

    EXPECT_STREQ(s2.c_str(), "Rallapalli");
    EXPECT_EQ(s2.size(), 10);
}

TEST(StringTest, AssignmentOperator) {
    String s1("Akash");
    String s2;

    s2 = s1;

    EXPECT_STREQ(s2.c_str(), "Akash");
    EXPECT_EQ(s2.size(), 5);
}

TEST(StringTest, SizeFunction) {
    String s("Rallapalli");
    EXPECT_EQ(s.size(), 10);
}

TEST(StringTest, CStringFunction) {
    String s("Test");
    EXPECT_STREQ(s.c_str(), "Test");
}

TEST(StringTest, Append) {
    String s1("Rallapalli");
    String s2("Akash");

    s1.append(s2);

    EXPECT_STREQ(s1.c_str(), "RallapalliAkash");
    EXPECT_EQ(s1.size(), 15);
}

//compare 
TEST(StringTest, CompareEqual) {
    String s1("abc");
    String s2("abc");

    EXPECT_EQ(s1.compare(s2), 0);
}

TEST(StringTest, CompareLess) {
    String s1("abc");
    String s2("bcd");

    EXPECT_LT(s1.compare(s2), 0);
}
TEST(StringTest, CompareGreater) {
    String s1("xyz");
    String s2("abc");

    EXPECT_GT(s1.compare(s2), 0);
}