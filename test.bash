#!/bin/bash
# SPDX-FileCopyrightText: 2026 Tomoya Suzuki
# SPDX-License-Identifier: BSD-3-Clause


ng () {
	echo ${1}行目のテスト失敗
	res=1
}


res=0

### NORMAL INPUT ###
out=$(echo "2+3" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 5.0 ]  || ng "$LINENO"

out=$(echo "8-3" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 5.0 ]  || ng "$LINENO"

out=$(echo "2*3" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 6.0 ]  || ng "$LINENO"

out=$(echo "4/2" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 2.0 ]  || ng "$LINENO"

out=$(echo "2*(2+3)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 10.0 ]  || ng "$LINENO"

out=$(echo "10/(2*(2+3))" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 1.0 ]  || ng "$LINENO"

out=$(echo "2*(2+3)-3*(1+2)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 1.0 ]  || ng "$LINENO"

out=$(echo "2(2+3)-3*(1+2)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 1.0 ]  || ng "$LINENO"

out=$(echo "sin(90)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 1.0 ]  || ng "$LINENO"

out=$(echo "cos(100+80)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = -1.0 ]  || ng "$LINENO"

out=$(echo "tan(100-100)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 0.0 ]  || ng "$LINENO"

out=$(echo "cos180" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = -1.0 ]  || ng "$LINENO"

out=$(echo "asin(0.5)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 30.0 ]  || ng "$LINENO"

out=$(echo "acos(-1)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 180.0 ]  || ng "$LINENO"

out=$(echo "arctan(1)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 45.0 ]  || ng "$LINENO"

out=$(echo "2*asin(0.5)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 60.0 ]  || ng "$LINENO"

out=$(echo "asin(0.5)^2" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 900.0 ]  || ng "$LINENO"

out=$(echo "pi" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 3.142 ]  || ng "$LINENO"

out=$(echo "pi2" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 6.283 ]  || ng "$LINENO"

out=$(echo "-2^2" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = -4.0 ]  || ng "$LINENO"

out=$(echo "2**3" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 8.0 ]  || ng "$LINENO"

out=$(echo "(-2)^(2+2)" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 16.0 ]  || ng "$LINENO"

out=$(echo "4^0.5" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 2.0 ]  || ng "$LINENO"

out=$(echo "9**0.5" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 3.0 ]  || ng "$LINENO"

out=$(echo "root16" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 4.0 ]  || ng "$LINENO"

out=$(echo "" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "ans2" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 0.0 ]  || ng "$LINENO"

out=$(echo "1.1114" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 1.111 ]  || ng "$LINENO"

out=$(echo "1.1115" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = 1.112 ]  || ng "$LINENO"

out=$(echo "-1.1114" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = -1.111 ]  || ng "$LINENO"

out=$(echo "-1.1115" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = -1.112 ]  || ng "$LINENO"

out=$(printf "2\nans+3\n" | ./calc)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = "$(printf '2.0\n5.0')" ]  || ng "$LINENO"

out=$(printf "2+3\n-2\nend\n" | script -qec "./calc" /dev/null)
[ "$?" = 0 ]       || ng "$LINENO"
echo "$out" | grep -q "5\.0" || ng "$LINENO"
echo "$out" | grep -q "3\.0" || ng "$LINENO"


### STRANGE INPUT ###
out=$(echo "3/0"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "root(-4)"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "2+"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "5*(1+3"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "4*/3"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "10^10000"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "asin(2)"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "acos(-2)"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "+2"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "1..2"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "1.2.3"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "a"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "2a2"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(echo "(2+3"| ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = "" ]  || ng "$LINENO"

out=$(printf "1/0\n2+3\n" | ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = 5.0 ]  || ng "$LINENO"

out=$(printf "asin(2)\n3*4\n" | ./calc)
[ "$?" = 1 ]       || ng "$LINENO"
[ "${out}" = 12.0 ]  || ng "$LINENO"


[ "${res}" = 0 ] && echo OK
exit $res
