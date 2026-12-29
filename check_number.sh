#!/bin/bash

read -p "Enter a number: " number

# Validate: must be an integer
if ! [[ "$number" =~ ^-?[0-9]+$ ]]; then
	echo "Invalid input: Please enter an integer"
	exit 1
fi

if [ "$number" -eq 0 ]; then
	echo "The number is Zero"
elif [ "$number" -gt 0 ]; then
	echo "The number is positive"
else
	echo "The number is negative"
fi

