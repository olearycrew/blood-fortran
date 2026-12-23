#!/bin/bash
# Acceptance test. Every tests/*.f90 and examples/*.f90 must give the same stdout and exit code
# as gfortran; every tests/bad/*.f90 must be refused by both compilers, on the same line,
# with exit code 1 and no executable. Usage: ./test.sh [FILE...]
set -u
cd "$(dirname "$0")" || exit 1
[ $# -gt 0 ] || ./build.sh || exit 1
t=$(mktemp -d) || exit 1
trap 'rm -rf "${t:?}"' EXIT
pass=0; fail=0
no() { fail=$((fail+1)); echo "FAIL $1: $2"; }
if [ $# -gt 0 ]; then list=("$@"); else list=(tests/*.f90 examples/*.f90 tests/bad/*.f90); fi
for f in "${list[@]}"; do
  rm -f "${t:?}"/*
  in=/dev/null; [ -f "${f%.f90}.in" ] && in=$PWD/${f%.f90}.in
  timeout 60 build/bfc "$f" -o "$t/b" 2>"$t/berr"; rc=$?
  case $f in
  tests/bad/*)
    if [ $rc -ne 1 ]; then no "$f" "exit $rc, wanted 1"
    elif [ -e "$t/b" ]; then no "$f" "left an executable"
    elif ! grep -qE "^$f:[1-9][0-9]*:[1-9][0-9]*: error: ." "$t/berr"; then no "$f" "no position: $(cat "$t/berr")"
    elif gfortran -std=f2018 -J "$t" "$f" -o "$t/g" 2>"$t/gerr"; then no "$f" "gfortran accepts it"
    elif [ -z "${f##*/no_*}" ]; then pass=$((pass+1)) # something is missing: gfortran points elsewhere
    elif ! grep -qE "^( *|$f:)$(sed -E "s|^$f:([0-9]+):.*|\1|;q" "$t/berr")( \||:)" "$t/gerr"; then no "$f" "gfortran blames another line: $(cat "$t/berr" "$t/gerr")"
    else pass=$((pass+1)); fi ;;
  *)
    if [ $rc -ne 0 ]; then no "$f" "$(head -c 600 "$t/berr")"; continue; fi
    gfortran -w -ffree-line-length-none -fcheck=bounds -J "$t" "$f" -o "$t/g" 2>"$t/gerr" || { no "$f" "gfortran: $(head -c 600 "$t/gerr")"; continue; }
    (cd "$t"; timeout 20 ./g one 'two words' <"$in" >g.out 2>g.err; echo $? >g.rc
     timeout 20 ./b one 'two words' <"$in" >b.out 2>b.err; echo $? >b.rc)
    if ! cmp -s "$t/g.rc" "$t/b.rc"; then no "$f" "exit $(cat "$t/b.rc"), gfortran $(cat "$t/g.rc"): $(head -c 300 "$t/b.err")"
    elif ! diff "$t/g.out" "$t/b.out" >"$t/d"; then no "$f" "output differs (< gfortran, > bfc)"; head -"${DIFF:-12}" "$t/d"
    else pass=$((pass+1)); fi ;;
  esac
done
echo "$pass passed, $fail failed"
[ $fail -eq 0 ]
