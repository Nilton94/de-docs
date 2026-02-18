#!/bin/bash

OPTION=$1

if [ $UID -eq 0 ]; then
	ROOT_STR="#"
else
	ROOT_STR="$"
fi

if [ $OPTION = "custom" ]; then
	NAME=$2
	HOST=$3
	PS1="\e[1;32m$NAME\e[0m@\e[1;35m$HOST\e[0m:\e[1;36m\w\e[0m $ROOT_STR "
else
	PS1="\e[1;32m\u\e[0m@\e[1;35m\h\e[0m:\e[1;36m\w\e[0m $ROOT_STR "
fi
