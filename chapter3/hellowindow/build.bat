@echo off
rem Build this example only with MSVC into .\build\ (see ..\..\build.bat to build everything).
rem Run from a "Developer Command Prompt for VS".

if not exist .\build mkdir .\build
pushd .\build

cl /nologo /W4 /WX /Od /Zi /MTd /DUNICODE /D_UNICODE /Fehellowindow.exe ..\hellowindow.c /link /subsystem:windows /opt:ref user32.lib gdi32.lib winmm.lib
set ERR=%errorlevel%

popd
exit /b %ERR%
