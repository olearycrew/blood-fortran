#!/bin/sh
# Builds the compiler and its runtime, both written in Blood, into build/.
set -eu
cd "$(dirname "$0")"
PATH="$PATH:$HOME/.blood/bin"
want=$(sed -n 's/.*toolchain[^"]*"\([0-9.]*\)".*/\1/p' workspace.blood)
have=$(blood --version | awk '{print $2}')
[ "$have" = "$want" ] || { echo "need Blood $want, found ${have:-none}: blood toolchain install $want" >&2; exit 1; }
mkdir -p build
blood build frt --emit staticlib -o build/frt.a
# Every program links the runtime, and ld is slow on its thousands of sections and symbols, so
# link it once here into a single object that shows only the frt_* entry points.
ld -r --gc-sections -e frt_init --force-group-allocation -T frt/frt.ld build/frt.a -o build/frt.o
objcopy --wildcard --keep-global-symbol='frt_*' --strip-unneeded build/frt.o
rm -f build/libfrt.a
ar rcs build/libfrt.a build/frt.o
blood build bfc -o build/bfc
