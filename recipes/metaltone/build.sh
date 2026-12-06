#!/bin/bash
# MetalTone (brummer10): one plugin, a single C++ file with its own copy of
# zita-resampler. "make mod" builds the DSP only (no X11/cairo UI, so the
# libxputty submodule, absent from GitHub's archive, is never used) and the
# bundle with MOD's .ttl files, which declare no UI. SSE_CFLAGS is forced
# empty: upstream picks it from the build machine's /proc/cpuinfo, we use
# the target flags instead.
#   build.sh <source dir> <output dir>
set -euo pipefail
src=$1 out=$2

make -C "$src/MetalTone" mod SSE_CFLAGS=
test -f "$src/MetalTone/MetalTone.lv2/MetalTone.so"
cp -a "$src/MetalTone/MetalTone.lv2" "$out/"
cp "$src/LICENSE" "$out/"
