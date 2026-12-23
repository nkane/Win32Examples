# Win32Examples

[![ci](https://github.com/nkane/Win32Examples/actions/workflows/ci.yml/badge.svg)](https://github.com/nkane/Win32Examples/actions/workflows/ci.yml)

Small, self-contained C programs that use the raw **Win32 API** (no MFC, no frameworks),
written while working through Charles Petzold's *Programming Windows, 5th Edition*. Each
chapter folder pairs a runnable example with a `README.md` of study notes on the concepts
behind it.

The code is Windows-only by design. It builds with MSVC (`build.bat` or CMake) on Windows,
and cross-compiles from macOS/Linux with mingw-w64. CI builds every example with both
toolchains and launches each one on a Windows runner.

## Examples

| Chapter | Example | Executable | What it does | Win32 concepts |
|---|---|---|---|---|
| [1 - The Basics](chapter1/README.md) | [`helloworld`](chapter1/helloworld/HelloMsg.c) | `hellomsg.exe` | Shows "Hello, World!" in a message box | `WinMain` entry point, `WINAPI`/`__stdcall`, `MessageBox`, the Windows header files, compile/link with `user32.lib` |
| [2 - Unicode](chapter2/README.md) | [`screensize`](chapter2/screensize/ScreenSize.c) | `screensize.exe` | Reports the screen resolution in a message box | `UNICODE`/`TCHAR`/`TEXT()`, A vs. W API variants, a `printf`-style `MessageBoxPrintf` built with varargs and `StringCchVPrintf`, `GetSystemMetrics(SM_CXSCREEN)` |
| [3 - Windows and Messages](chapter3/README.md) | [`hellowindow`](chapter3/hellowindow/hellowindow.c) | `hellowindow.exe` | Opens a resizable window with centered text | `WNDCLASS` + `RegisterClass`, `CreateWindow`, `ShowWindow`/`UpdateWindow`, the `GetMessage`/`TranslateMessage`/`DispatchMessage` loop, a window procedure handling `WM_CREATE`/`WM_PAINT`/`WM_DESTROY`, `BeginPaint`/`DrawText`, `DefWindowProc`, `PlaySound` |
| [4 - Text Output](chapter4/README.md) | [`system-metrics-text`](chapter4/system-metrics-text/main.c) | `sysmets.exe` | A scrollable table of ~75 `GetSystemMetrics` values | `GetTextMetrics` and character-cell layout, `WM_SIZE`, vertical and horizontal scroll bars with `SCROLLINFO`, `ScrollWindow`, painting only the invalid rectangle (`rcPaint`), `TextOut` and `SetTextAlign` |
| [5 - Basic Drawing](chapter5/README.md) | [`devcaps1`](chapter5/devcaps1/main.c) | `devcaps1.exe` | Lists the display's `GetDeviceCaps` values | Device contexts (`HDC`), `GetDeviceCaps` (size, resolution, color depth, DPI, aspect ratio), text layout in system-font units |

All examples are built as Unicode (`UNICODE` / `_UNICODE` defined), as the book recommends.
They also compile cleanly as ANSI.

## Screenshots

Captured automatically by CI on a `windows-latest` runner (Windows Server 2025, 1024x768):

| `hellomsg` | `screensize` |
|---|---|
| ![hellomsg](docs/screenshots/hellomsg.png) | ![screensize](docs/screenshots/screensize.png) |

| `hellowindow` | `sysmets` |
|---|---|
| ![hellowindow](docs/screenshots/hellowindow.png) | ![sysmets](docs/screenshots/sysmets.png) |

| `devcaps1` |
|---|
| ![devcaps1](docs/screenshots/devcaps1.png) |

## Building

Every build drops five `.exe` files: `hellomsg`, `screensize`, `hellowindow`, `sysmets`
and `devcaps1`.

### Windows: MSVC with `build.bat`

Open a **Developer Command Prompt for VS** (or the x64 Native Tools prompt) and run:

```bat
build.bat
```

This builds everything into `build\` with `cl /W4 /WX`. Each chapter folder also has its
own `build.bat` that builds just that example into `<example>\build\`, in the
Handmade Hero-style "one batch file, no project" workflow the repo started with.

### Windows: CMake

```bat
cmake -S . -B build\cmake
cmake --build build\cmake --config Release
```

Executables land in `build\cmake\bin\<config>\`. This also works with the CMake support in
Visual Studio and VS Code: open the folder.

Options:

| Option | Default | Meaning |
|---|---|---|
| `WIN32EX_UNICODE` | `ON` | Define `UNICODE`/`_UNICODE` |
| `WIN32EX_WARNINGS_AS_ERRORS` | `OFF` | Add `/WX` (MSVC) or `-Werror` (GCC/Clang) |

### macOS / Linux: cross-compile with mingw-w64

Install the toolchain (`brew install mingw-w64` or `sudo apt install gcc-mingw-w64-x86-64`), then:

```sh
./build.sh               # -> build/mingw/*.exe
WERROR=1 ./build.sh      # treat warnings as errors (what CI does)
```

Or use CMake with the bundled toolchain file:

```sh
cmake -S . -B build/cmake-mingw -DCMAKE_TOOLCHAIN_FILE=cmake/mingw-w64-x86_64.cmake
cmake --build build/cmake-mingw     # -> build/cmake-mingw/bin/*.exe
```

To build a single file by hand:

```sh
x86_64-w64-mingw32-gcc -DUNICODE -D_UNICODE -Wall -Wextra \
    chapter3/hellowindow/hellowindow.c -o hellowindow.exe -mwindows -lwinmm
```

`-mwindows` selects the GUI subsystem (no console window) and links `user32`/`gdi32`.
Copy the resulting `.exe` to a Windows machine or VM to run it. Wine may run them too, but
that has not been tested.

## Running

Run the executables from Explorer or a prompt. The two message-box examples exit when you
click OK. The windowed examples exit when you close the window.

`hellowindow` calls `PlaySound("hellowin.wav")` on startup, as in the book. The WAV file
is not included. Drop any `hellowin.wav` next to the executable (or in the working
directory) to hear it. Without the file the program stays silent.

## Continuous integration

[`.github/workflows/ci.yml`](.github/workflows/ci.yml) runs on every push and pull request:

- **MSVC (windows-latest)**: the root `build.bat`, every per-example `build.bat`, and the
  CMake build, all with warnings as errors. It then launches each executable, checks that
  it is still running after a few seconds, and uploads a screenshot of each one as the
  `screenshots-windows` artifact.
- **mingw-w64 (ubuntu-latest)**: `WERROR=1 ./build.sh` plus the CMake toolchain build. The
  cross-compiled executables are uploaded as the `win32examples-mingw-x64` artifact.

## Repository layout

```
.
├── build.bat                 # MSVC: build all examples into build\
├── build.sh                  # mingw-w64: build all examples into build/mingw/
├── CMakeLists.txt            # CMake build (MSVC or mingw-w64)
├── cmake/
│   └── mingw-w64-x86_64.cmake  # cross-compilation toolchain file
├── chapter1/                 # The Basics
│   ├── README.md             #   study notes
│   └── helloworld/           #   HelloMsg.c + build.bat
├── chapter2/                 # An Introduction to Unicode
│   └── screensize/
├── chapter3/                 # Windows and Messages
│   └── hellowindow/
├── chapter4/                 # An Exercise in Text Output
│   └── system-metrics-text/  #   main.c + sysmetrics.h
├── chapter5/                 # Basic Drawing
│   └── devcaps1/
├── docs/screenshots/         # CI-captured screenshots used in this README
└── .github/workflows/ci.yml
```

## References

- Charles Petzold, *Programming Windows, 5th Edition* (Microsoft Press, 1998). These examples follow the book.
- Microsoft Learn: [Get Started with Win32 and C++](https://learn.microsoft.com/en-us/windows/win32/learnwin32/learn-to-program-for-windows)
- Microsoft Learn: [Window Messages](https://learn.microsoft.com/en-us/windows/win32/learnwin32/window-messages), [`GetSystemMetrics`](https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-getsystemmetrics), [`GetDeviceCaps`](https://learn.microsoft.com/en-us/windows/win32/api/wingdi/nf-wingdi-getdevicecaps), [About Scroll Bars](https://learn.microsoft.com/en-us/windows/win32/controls/about-scroll-bars)
- Microsoft Learn: [Working with Strings (Unicode in the Windows API)](https://learn.microsoft.com/en-us/windows/win32/learnwin32/working-with-strings)
- [Handmade Hero](https://handmadehero.org/): the source of the `build.bat` + `cl` workflow used here.
- [mingw-w64](https://www.mingw-w64.org/)

## License

[MIT](LICENSE)
