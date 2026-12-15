if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

rm $str.REL 2>/dev/null
rm $str.LST 2>/dev/null

ntvcm FOR $str
ntvcm LOADER $str/M/S/L,MLIB

rm $str.REL 2>/dev/null
rm $str.LST 2>/dev/null


