if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

rm $str.ASM 2>/dev/null
rm $str.PRN 2>/dev/null
rm $str.HEX 2>/dev/null
rm $str.COM 2>/dev/null

ntvcm CC $str
ntvcm ASM $str
ntvcm LOAD $str

rm $str.PRN 2>/dev/null
rm $str.ASM 2>/dev/null
rm $str.HEX 2>/dev/null
