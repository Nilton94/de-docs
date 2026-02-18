#!/bin/bash
# Integer operations
echo -e "\e[1;44mINTEGER OPERATIONS\e[0m\n"
echo -e "\e[1;33mlet operator\e[0m\n"

no1=4
no2=5

printf "Variables values -> no1: %s, no2: %s\n" $no1 $no2

let result1=no1+no2
echo "let result=no1+no2: $result1" 

let no1++
echo "let no1++: $no1"

let no1--
echo "let no1--: $no1"

let no1+=6
echo "let no1+=6: $no1"

let no1-=6
echo "let no1-=6: $no1"

echo -e "\n\e[1;33m[] and () operators\e[0m\n"
printf "Variables values -> no1: %s, no2: %s\n" $no1 $no2

echo "result=\$[ no1 + no2 ]: $[ no1 + no2 ]"
echo "result=\$[ \$no1 + 5 ]: $[ $no1 + 5 ]"
echo "result=\$(( no1 + 50 )): $(( no1 + 50 ))"
echo "result=\`expr 3 + 4\`: `expr 3 + 4`"
echo "result=\$(expr \$no1 + 5): $(expr $no1 + 5)"

echo -e "\n\e[1;44mFLOAT OPERATIONS\e[0m\n"

var=$(echo "4 * 0.56" | bc)
echo "echo \"4 * 0.56\" | bc: $var"

no=54
no2=100
result=`echo "$no * 1.5" | bc`
printf "Var no = %s\n" $no
echo "\`echo \"$no * 1.5\" | bc\`: $result"
echo "echo \"scale=2;3/8\" | bc: $(echo "scale=2;3/8" | bc)"
echo "echo \"obase=2;$no\" | bc: $(echo "obase=2;$no" | bc)"
echo "echo \"sqrt(100)\" | bc: $(echo "sqrt(100)" | bc)"
echo "echo \"10^10\" | bc: $(echo "10^10" | bc)"
