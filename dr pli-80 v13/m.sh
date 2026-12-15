if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

rm XXDATA.\$\$\$ 2>/dev/null
rm $str.REL 2>/dev/null
rm $str.SYM 2>/dev/null
rm $str.COM 2>/dev/null

ntvcm PLI $str
# ntvcm PLI $str \$L\$I\$S >$str.LST
ntvcm LINK $str

rm $str.REL 2>/dev/null
rm $str.SYM 2>/dev/null
rm XXDATA.\$\$\$ 2>/dev/null
