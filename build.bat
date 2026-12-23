@echo off
rem Build every example with MSVC (cl.exe) into build\.
rem Run from a "Developer Command Prompt for VS" (or after vcvars64.bat).
setlocal

where cl >nul 2>nul
if errorlevel 1 (
    echo error: cl.exe not found. Open a Developer Command Prompt for VS first.
    exit /b 1
)

set ROOT=%~dp0
set CFLAGS=/nologo /W4 /WX /Od /Zi /MTd /DUNICODE /D_UNICODE
set LIBS=user32.lib gdi32.lib winmm.lib

if not exist "%ROOT%build" mkdir "%ROOT%build"
pushd "%ROOT%build"

call :build hellomsg    "%ROOT%chapter1\helloworld\HelloMsg.c"          || goto :fail
call :build screensize  "%ROOT%chapter2\screensize\ScreenSize.c"        || goto :fail
call :build hellowindow "%ROOT%chapter3\hellowindow\hellowindow.c"      || goto :fail
call :build sysmets     "%ROOT%chapter4\system-metrics-text\main.c"     || goto :fail
call :build devcaps1    "%ROOT%chapter5\devcaps1\main.c"                || goto :fail

popd
echo Built all examples into %ROOT%build
exit /b 0

:build
cl %CFLAGS% /Fe%1.exe /Fo%1.obj /Fd%1.pdb %2 /link /subsystem:windows /opt:ref %LIBS%
exit /b %errorlevel%

:fail
popd
echo Build failed.
exit /b 1
