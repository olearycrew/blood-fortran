#!/bin/sh
# Builds the compiler and its runtime, both written in Blood, into build/.
set -eu
cd "$(dirname "$0")"
PATH="$PATH:$HOME/.blood/bin"
want=$(sed -n 's/.*toolchain[^"]*"\([0-9.]*\)".*/\1/p' workspace.blood)
have=$(blood --version | awk '{print $2}')
[ "$have" = "$want" ] || { echo "need Blood $want, found ${have:-none}: blood toolchain install $want" >&2; exit 1; }
mkdir -p build
blood build frt --emit staticlib -o build/libfrt.a
blood build bfc -o build/bfc
