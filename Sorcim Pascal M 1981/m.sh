#!/bin/bash

if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

rm $str.PCO 2>/dev/null

ntvcm -c PRUN PASCAL $str.PAS, L=$str.LST
ntvcm -p -c PRUN $str.PCO
ntvcm -p -c PRUNZ80 $str.PCO

rm $str.PCO 2>/dev/null
rm $str.LST 2>/dev/null
