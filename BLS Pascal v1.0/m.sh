#!/bin/sh
set -eu

if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

CDPATH= cd -- "$(dirname -- "$0")"
exec ntvcm -c BLSPASCL.COM "$@" < /dev/null
