#!/bin/bash

echo -e "\e[1;35mTo export a variable, use export var\e[0m"

printf "Value from env variable PATH: %s" $PATH

CUSTOM_VAR="custom var"
export CUSTOM_VAR

echo -e "\e[1;35m\nCustom var created and exported with value $CUSTOM_VAR\e[0m"

# To avoid break lines when returning values, we can use tr to substitute special commands, like \n
printf "\nGetting the custom variable from env: %s\n" "$(env | grep "CUSTOM" | tr '\n' ' - ')"

