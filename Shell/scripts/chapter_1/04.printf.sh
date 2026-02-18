#!/bin/bash
# printf receives formatted strings in double quotes followed by the values delimited by spaces
printf "%-5s %-10s %-4s\n" No Name Mark
printf "%-5s %-10s %-4.2f\n" 1 Sarath 80.3456
printf "%-5s %-10s %-4.2f\n" 2 James 90.9989
printf "%-5s %-10s %-4.2f\n" 3 Jeff 77.564
printf "%-5s %-10s %-4.2f\n" 4 Test 45.5454
# -5: reserve 5 characters for this variable, aligned to the left (-)
# -4.2f: left aligned, with 4 characters and rounding up to 2 decimal places

# Full example
printf "Name: %s, Age: %d, Grade: %f, Initial: %c\n" "Alice" 30 9.5 A
