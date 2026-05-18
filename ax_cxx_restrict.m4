#
# SYNOPSIS
#
#   AX_CXX_RESTRICT
#
# DESCRIPTION
#
#   Detect support for C++ restrict-like keywords.
#
#   Preference order:
#
#     __restrict__
#     __restrict
#
#   Result:
#
#     CPP_RESTRICT
#
#   is set to the detected keyword or empty if unsupported.
#
# LICENSE
#
#   Copyright (c) 2026 Yuri Voinov <yvoinov@gmail.com>
#
#   Copying and distribution of this file, with or without modification, are
#   permitted in any medium without royalty provided the copyright notice
#   and this notice are preserved. This file is offered as-is, without any
#   warranty.
#
#serial 2

AC_DEFUN([AX_CXX_RESTRICT],
[
  AC_REQUIRE([AC_PROG_CXX])
  AC_LANG_PUSH([C++])
  AC_CACHE_CHECK(
    [for C++ restrict keyword support],
    [ax_cv_cxx_restrict],
    [
      ax_cv_cxx_restrict=
      for ax_kw in __restrict__ __restrict; do
        AC_COMPILE_IFELSE(
          [
            AC_LANG_PROGRAM(
              [
                void foo(int* $ax_kw p)
                {
                  *p = 42;
                }
              ],
              [
                int x = 0;
                foo(&x);
                return 0;
              ]
            )
          ],
          [
            ax_cv_cxx_restrict=$ax_kw
            break
          ],
          []
        )
      done
    ]
  )
  AC_LANG_POP([C++])
  CPP_RESTRICT="$ax_cv_cxx_restrict"
])
