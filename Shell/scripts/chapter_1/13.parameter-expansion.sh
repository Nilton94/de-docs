#!/bin/bash
# Parameter expression that display only if parameter exists
# ${parameter:+expression}

PATH1="/test"
echo "${PATH1:+:$PATH1}"

PATH2=""
echo "${PATH2:+:$PATH2}"

echo "${PATH3:+:$PATH3}"

# To use default values, pass the :- parameter
echo "${PATH3:-/test3}" 
