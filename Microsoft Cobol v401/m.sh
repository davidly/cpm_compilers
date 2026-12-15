if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(printf %s "$1" | tr a-z A-Z)

rm $str.REL 2>/dev/null
rm $str.PRN 2>/dev/null
rm $str.COM 2>/dev/null

ntvcm COBOL $str,$str=$str

ntvcm L80 $str,$str/N/E

rm $str.REL 2>/dev/null
rm $str.PRN 2>/dev/null
