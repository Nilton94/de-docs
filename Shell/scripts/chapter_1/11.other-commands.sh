#!/bin/bash
# Lenght and current user
echo "The lenght of test is ${#123}"

echo "Print the current shell: $SHELL | $0"

# Check for super user
# [] can only be used with if statements or conditional flows (?)
echo "Check for root user with equality"

if [ $UID -eq 0 ]; then
	echo "User is root user"
else
	echo "User is not root user"
fi

if [ $UID = 0 ]; then
	echo "User is root user"                                                                                                           
else                                                                                                                                       
        echo "User is not root user"                                                                                                       
fi  

echo "Check for superuser with inequality"

if [ $UID -ne 0 ]; then
        echo "User is not root user"
else
        echo "User is root user"
fi
