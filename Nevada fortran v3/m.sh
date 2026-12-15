if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

ntvcm FORT $str
ntvcm FRUN $str.c

rm $str.LST 2>/dev/null
rm $str.OBJ 2>/dev/null

ntvcm $str

