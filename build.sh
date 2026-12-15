#!/bin/bash
set -euo pipefail
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
build_dir="$script_dir/x64/cmake"

cmake -S "$script_dir" -B "$build_dir" -DCMAKE_BUILD_TYPE=Release
cmake --build "$build_dir" --parallel

OutDir="$script_dir/x64/Linux.bin"
mkdir -p $OutDir

DLL="$script_dir/AudioCodecs/x64/linux/bin/AudioCodecs.amd64.so"
strip --only-keep-debug -o "$OutDir/AudioCodecs.amd64.dbg" "$DLL"
strip --strip-unneeded -o "$OutDir/AudioCodecs.amd64.so" "$DLL"
objcopy --add-gnu-debuglink="$OutDir/AudioCodecs.amd64.dbg" "$OutDir/AudioCodecs.amd64.so"
