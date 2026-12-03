#!/usr/bin/env bash
# Build the game library for Linux x86_64, Windows x64 and Windows x86 (MashedD Q2PRO install).
# Output: out/linux64/gamex86_64.so, out/win64/gamex86_64.dll, out/win32/gamex86.dll
set -Eeuo pipefail
cd "$(dirname -- "$(readlink -f -- "$0")")"
rm -rf out; mkdir -p out/linux64 out/win64 out/win32
build() { make clean >/dev/null 2>&1 || true; make "$@" >build.log 2>&1 || { tail -20 build.log; exit 1; }; }
build YQ2_OSTYPE=Linux YQ2_ARCH=x86_64;                                         cp release/game.so  out/linux64/gamex86_64.so
build YQ2_OSTYPE=Windows YQ2_ARCH=x86_64 CC=x86_64-w64-mingw32-gcc;             cp release/game.dll out/win64/gamex86_64.dll
build YQ2_OSTYPE=Windows YQ2_ARCH=i386 CC=i686-w64-mingw32-gcc;                 cp release/game.dll out/win32/gamex86.dll
make clean >/dev/null 2>&1 || true
file out/*/*
