if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

rm $str.REL 2>/dev/null
rm $str.MAC 2>/dev/null
rm $str.LST 2>/dev/null
rm $str.COM 2>/dev/null

ntvcm CCZ /S0 $str
ntvcm ABBRUCH $str.LST
ntvcm M80 =$str/Z
ntvcm L80 $str/N,XXXMAIN,$str,LIB/S/E

rm $str.REL 2>/dev/null
rm $str.MAC 2>/dev/null
rm $str.LST 2>/dev/null

