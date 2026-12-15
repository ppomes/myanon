AC_INIT([myanon], [0.8.9], [pierre.pomes@gmail.com])
AC_CONFIG_MACRO_DIR([m4])
AM_INIT_AUTOMAKE([-Wall -Werror foreign])
AC_CONFIG_SRCDIR([config.h.in])
AC_CONFIG_HEADERS([config.h])

# Checks for programs.
AC_PROG_CC
AC_PROG_YACC
AC_PROG_LEX(noyywrap)
AC_PROG_INSTALL
AM_PROG_AR
AC_PROG_RANLIB

# Arguments
AC_ARG_WITH([python],
            [AS_HELP_STRING([--with-python@<:@=DIR@:>@],
                            [enable Python support @<:@default=no@:>@, optionally specify python install prefix])],
            [with_python=$withval],
            [with_python="no"])

# Legacy jq option (deprecated)
AC_ARG_ENABLE([jq],
              [AS_HELP_STRING([--enable-jq],
                              [Deprecated - JSON support is now built-in])],
              [AC_MSG_WARN([--enable-jq is deprecated and has no effect. JSON support is now built-in without external dependencies.])])

AC_ARG_WITH([openssl],
            [AS_HELP_STRING([--with-openssl@<:@=DIR@:>@],
                            [use OpenSSL for HMAC-SHA256 instead of bundled implementation, optionally specify install prefix])],
            [with_openssl=$withval],
            [with_openssl="no"])

if test "$with_openssl" != "no"; then
    if test "$with_openssl" != "yes"; then
        export PKG_CONFIG_PATH="$with_openssl/lib/pkgconfig:$PKG_CONFIG_PATH"
    fi
    PKG_CHECK_MODULES([OPENSSL], [libcrypto], [],
                      [AC_MSG_ERROR([OpenSSL libcrypto not found])])
    AC_DEFINE([HAVE_OPENSSL], [1], [Define to 1 if using OpenSSL for HMAC.])
fi
AM_CONDITIONAL([USE_OPENSSL], [test "$with_openssl" != "no"])

AC_ARG_WITH([system-uthash],
            [AS_HELP_STRING([--with-system-uthash@<:@=DIR@:>@],
                            [use the uthash.h header installed on the system instead of the bundled copy, optionally specify install prefix])],
            [with_system_uthash=$withval],
            [with_system_uthash="no"])

if test "$with_system_uthash" = "no"; then
    UTHASH_CFLAGS='-I$(top_srcdir)/uthash'
else
    UTHASH_CFLAGS=""
    if test "$with_system_uthash" != "yes"; then
        # make runs in subdirectories: the include path has to be absolute
        uthash_incdir=`cd "$with_system_uthash/include" 2>/dev/null && pwd`
        if test -z "$uthash_incdir"; then
            AC_MSG_ERROR([$with_system_uthash/include is not a directory])
        fi
        UTHASH_CFLAGS="-I$uthash_incdir"
    fi
    save_CPPFLAGS="$CPPFLAGS"
    CPPFLAGS="$CPPFLAGS $UTHASH_CFLAGS"
    AC_CHECK_HEADER([uthash.h], [],
                    [AC_MSG_ERROR([uthash.h not found on the system])])
    CPPFLAGS="$save_CPPFLAGS"
fi
AC_SUBST([UTHASH_CFLAGS])

# Checks flex/bison version
AC_PATH_PROG([FLEX],[flex])
AX_PROG_FLEX_VERSION([2.6.0],,AC_MSG_ERROR([GNU flex 2.6+ is required]))

AC_PATH_PROG([BISON],[bison])
AX_PROG_BISON_VERSION([3.0.0],,AC_MSG_ERROR([GNU bison v3+ is required]))

# Checks for header files.
AC_CHECK_HEADERS(stdio.h, ,[AC_MSG_ERROR([Cannot find stdio.h header])])
AC_CHECK_HEADERS(stddef.h, ,[AC_MSG_ERROR([Cannot find stddef.h header])])
AC_CHECK_HEADERS(stdlib.h, ,[AC_MSG_ERROR([Cannot find stdlib.h header])])
AC_CHECK_HEADERS(stdbool.h, ,[AC_MSG_ERROR([Cannot find stdbool.h header])])
AC_CHECK_HEADERS(stdint.h, ,[AC_MSG_ERROR([Cannot find stdint.h header])])
AC_CHECK_HEADERS(strings.h, ,[AC_MSG_ERROR([Cannot find string.h header])])
AC_CHECK_HEADERS(errno.h, ,[AC_MSG_ERROR([Cannot find errno.h header])])
AC_CHECK_HEADERS(getopt.h, ,[AC_MSG_ERROR([Cannot find getopt.h header])])
AC_CHECK_HEADERS(sys/time.h, ,[AC_MSG_ERROR([Cannot find sys/time.h header])])

# Check python dependencies
if test "$with_python" != "no"; then
    if test "$with_python" != "yes"; then
        export PATH="$with_python/bin:$PATH"
    fi
    AM_PATH_PYTHON([3])
    AC_ARG_VAR([PYTHON_INCLUDE], [Include flags for python, bypassing python-config])
    AC_ARG_VAR([PYTHON_LIBS], [ldflags flags for python, bypassing python-config])
    AC_PATH_PROGS([PYTHON_CONFIG],
                   [python$PYTHON_VERSION-config python-config],
                   [no],
                   [`dirname $PYTHON`])
    AS_IF([test "$PYTHON_CONFIG" = no], [AC_MSG_ERROR([cannot find python-config for $PYTHON.])])
    AC_MSG_CHECKING([python include flags])
    PYTHON_INCLUDE=`$PYTHON_CONFIG --includes`
    AC_MSG_RESULT([$PYTHON_INCLUDE])
    AC_MSG_CHECKING([python ldflags flags])
    PYTHON_LIBS=`$PYTHON_CONFIG --embed --ldflags`
    AC_MSG_RESULT([$PYTHON_LIBS])

    AC_SUBST([PYTHON_LIBS])

    CPPFLAGS="$CPPFLAGS $PYTHON_INCLUDE"
    LDFLAGS="$LDFLAGS $PYTHON_LIBS"

    AC_DEFINE([HAVE_PYTHON], ["yes"], [Define to "yes" if Python support is enabled.])
    AC_SUBST([PYTHON_SUPPORT], [yes])
fi


AC_CONFIG_FILES([Makefile
                 hmac/Makefile
                 main/Makefile])
AC_OUTPUT
