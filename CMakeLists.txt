cmake_minimum_required(VERSION 3.16)
project(Win32Examples LANGUAGES C)

if(NOT WIN32)
    message(FATAL_ERROR "These examples target the Win32 API. Build on Windows, "
                        "or cross-compile with -DCMAKE_TOOLCHAIN_FILE=cmake/mingw-w64-x86_64.cmake")
endif()

option(WIN32EX_WARNINGS_AS_ERRORS "Treat compiler warnings as errors" OFF)
option(WIN32EX_UNICODE "Build with UNICODE/_UNICODE (as in Programming Windows)" ON)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)

# Example name -> sources (and extra libraries beyond user32/gdi32).
set(WIN32EX_EXAMPLES hellomsg screensize hellowindow sysmets devcaps1)
set(hellomsg_SOURCES    chapter1/helloworld/HelloMsg.c)
set(screensize_SOURCES  chapter2/screensize/ScreenSize.c)
set(hellowindow_SOURCES chapter3/hellowindow/hellowindow.c)
set(sysmets_SOURCES     chapter4/system-metrics-text/main.c chapter4/system-metrics-text/sysmetrics.h)
set(devcaps1_SOURCES    chapter5/devcaps1/main.c)
set(hellowindow_LIBS    winmm)

foreach(name IN LISTS WIN32EX_EXAMPLES)
    add_executable(${name} WIN32 ${${name}_SOURCES})
    target_link_libraries(${name} PRIVATE user32 gdi32 ${${name}_LIBS})
    if(WIN32EX_UNICODE)
        target_compile_definitions(${name} PRIVATE UNICODE _UNICODE)
    endif()
    if(MSVC)
        target_compile_options(${name} PRIVATE /W4 $<$<BOOL:${WIN32EX_WARNINGS_AS_ERRORS}>:/WX>)
    else()
        target_compile_options(${name} PRIVATE -Wall -Wextra -Wpedantic
                               $<$<BOOL:${WIN32EX_WARNINGS_AS_ERRORS}>:-Werror>)
    endif()
endforeach()
