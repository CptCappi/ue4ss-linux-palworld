#!/bin/bash
set -euo pipefail
test -f GH1/compat.S
git submodule update --init --recursive
mkdir -p build_linux
gcc -fPIC -c GH1/compat.S -o build_linux/compat.o
flags="-static-libstdc++ -static-libgcc"
for symbol in __isoc23_strtol __isoc23_strtoul __isoc23_strtoll __isoc23_strtoull __isoc23_sscanf fmod; do
  flags+=" -Wl,--wrap=$symbol"
done
cmake -S . -B build_linux -G Ninja -DCMAKE_BUILD_TYPE=Game__Dev__Linux64 \
 -DUE4SS_GUI_ENABLED=OFF -DUE4SS_INPUT_ENABLED=OFF -DUE4SS_PROFILERS=OFF \
 "-DCMAKE_SHARED_LINKER_FLAGS=$flags $PWD/build_linux/compat.o" \
 "-DCMAKE_EXE_LINKER_FLAGS=-static-libstdc++ -static-libgcc"
cmake --build build_linux --target UE4SS --parallel 3
strip --strip-debug -o build_linux/libUE4SS.so build_linux/Game__Dev__Linux64/lib/libUE4SS.so
sha256sum build_linux/libUE4SS.so
