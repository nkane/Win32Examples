#!/bin/sh
# Cross-compile every example with mingw-w64 (macOS/Linux) into build/mingw/.
# Usage: ./build.sh            (warnings shown)
#        WERROR=1 ./build.sh   (warnings are errors, as in CI)
set -eu

CC=${CC:-x86_64-w64-mingw32-gcc}
OUT=build/mingw
CFLAGS="-std=c11 -O2 -Wall -Wextra -Wpedantic -DUNICODE -D_UNICODE"
[ "${WERROR:-0}" = "1" ] && CFLAGS="$CFLAGS -Werror"

cd "$(dirname "$0")"
mkdir -p "$OUT"

build() {
    name=$1; shift
    echo "  CC  $OUT/$name.exe"
    # shellcheck disable=SC2086
    "$CC" $CFLAGS "$@" -o "$OUT/$name.exe" -mwindows -luser32 -lgdi32 -lwinmm
}

build hellomsg    chapter1/helloworld/HelloMsg.c
build screensize  chapter2/screensize/ScreenSize.c
build hellowindow chapter3/hellowindow/hellowindow.c
build sysmets     chapter4/system-metrics-text/main.c
build devcaps1    chapter5/devcaps1/main.c
