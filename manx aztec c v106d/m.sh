if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

rm $str.LST 2>/dev/null
rm $str.SYM 2>/dev/null
rm $str.ASM 2>/dev/null
rm $str.O 2>/dev/null
rm $str.COM 2>/dev/null

ntvcm CC  -DAZTECCPM -T -F -DCPMTIME $str.C
ntvcm AS -L $str.ASM
ntvcm LN -T $str.O M.LIB C.LIB

rm $str.LST 2>/dev/null
rm $str.SYM 2>/dev/null
rm $str.ASM 2>/dev/null
rm $str.O 2>/dev/null
