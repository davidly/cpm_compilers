if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

ntvcm BASCOM $str=$str.BAS/Z
ntvcm L80 $str,$str/N/E


