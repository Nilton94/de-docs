#!/bin/bash

# Echo works with double, single, and no quotes
echo "Testing echo.."
echo Testing echo 2...
echo 'Testing echo 3...'

# Print special characters, like ! requires no double quotes, or using scape with double quotes
echo "Scaping \!"
echo No scape !
echo 'No scape !' 

# Echo without quotes don't accept semicolons
echo echo ; without ; quotes

# Variable substitutions don't work with single quotes
