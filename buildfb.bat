@echo off
rem Build the FreeBASIC Nuklear GDI demo (pure FB, no C sources)
rem modules:
rem   main.bas              program entry + window loop
rem   nuklear_gdi.bas       GDI backend (translation of nuklear_gdi.h)
rem   overview_helpers.bas  nk_context internal field accessors
rem libnuklear.a           prebuilt nuklear core (C library)
set FBC="C:\Users\Administrator\Documents\Default Project\PaulSquires-WinFBE\toolchains\FreeBASIC-1.10.1-winlibs-gcc-9.3.0\fbc32.exe"
cd /d %~dp0
%FBC% main.bas nuklear_gdi.bas overview_helpers.bas -p "lib/win32"
