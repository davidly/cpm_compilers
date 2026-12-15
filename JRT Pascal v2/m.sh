if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

rm $str.INT 2>/dev/null

ntvcm JRTPAS2 $str
ntvcm -p EXEC $str.int

rm $str.INT 2>/dev/null


