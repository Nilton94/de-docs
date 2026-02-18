#!/bin/bash
echo -e "\e[1;43mList of PATH values:\n\e[0m"
echo $PATH

echo -e "\n\e[1;43mAdding new value to PATH:\n\e[0m"  
export PATH="$PATH:/scripts"
echo $PATH

echo "Printing other env vars:"
printf "* HOME: %-s\n* PWD: %-s\n* USER: %-s\n* UID: %-s\n* SHELL: %-s" $HOME $PWD $USER $UID $SHELL
