#!/bin/bash
# Print env variables
echo "List of environment variables:"
env

# Print variables of a specific process
echo -e "\e[1;44m Getting the PID of the newest process \e[0m"
PID=$(pgrep -n)

printf "Getting the env variables of PID %s\n" $PID
cat /proc/$PID/environ

# Print variables with substitution of the default separator (\0 - null character) by new line
echo -e "\e[1;42m\nPrinting variables of process $PID with delimiter newline \e[0m"
cat /proc/$PID/environ | tr '\0' '\n'
