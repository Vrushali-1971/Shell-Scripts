#!/bin/bash
read -p "Enter a number: " number
if ! [[ "$number" =~ ^-?[0-9]+$ ]]; then
	echo "Invalid input: Alphabet or non-number detected. Exiting..."
        exit 1
fi
if [ "$number" -lt 0 ]; then
	echo "Please enter a number greater than or equal to zero"
	exit 1
fi
first=1
while [ "$number" -ge 0 ]; do
	if [ "$first" -eq 1 ]; then
		printf "%s" "$number"
		first=0
        else
        
                printf ", %s" "$number"
	fi
        ((number--))
done

echo ""
echo "done!"
