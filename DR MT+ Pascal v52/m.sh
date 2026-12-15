if [ $# -eq 0 ]; then echo "usage: ./m.sh benchmark, e.g. ./m.sh sieve" >&2; exit 1; fi

str=$(tr '[a-z]' '[A-Z]' <<< $1)

ntvcm MTPLUS $str \$Z
ntvcm LINKMT $str,paslib,fpreals
# ntvcm LINKMT %1,paslib
