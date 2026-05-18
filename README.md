# check-cpp-restrict
[![License](https://img.shields.io/badge/License-GPL%20v2-blue.svg)](https://github.com/yvoinov/check-cpp-restrict/blob/main/LICENSE)

## M4 macro for autoconf to check and set C++ restrict attribute value

The restrict attribute (extension) has been supported for many years, starting with the C++11 standard. However, not only is this extension poorly documented, but there's no test macro or way to detect its support.

This M4 macro is designed to correct this obvious defect, at least at the autotools level.

The macro sequentially checks the standard (de facto) attribute forms for compilation. If compilation is successful, the first value found wins and is set as the result in the CPP_RESTRICT environment variable.

If no one wins, the variable remains empty.

To use, add a macro to configure.ac as shown below (for C++ code):

```sh
dnl Check if the compiler supports the restrict keyword
AX_CXX_RESTRICT
if test "x$CPP_RESTRICT" != "x"; then
  CXXFLAGS="$CXXFLAGS -DCPP_RESTRICT=$CPP_RESTRICT"
else
  CXXFLAGS="$CXXFLAGS -DCPP_RESTRICT="
fi
```
Then the macro is simply inserted into the code (example):

```c
	void Foo(int *CPP_RESTRICT Bar)
```
