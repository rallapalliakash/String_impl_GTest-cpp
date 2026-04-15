#pragma once
#include <cstring>

class String
{
private:
    char* data;
    size_t length;

public:
    String(const char* str = "");
    String(const String& other);
    String& operator=(const String& other);
    ~String();

    size_t size() const;
    const char* c_str() const;

    void append(const String& other);
    int compare(const String& other) const;
};