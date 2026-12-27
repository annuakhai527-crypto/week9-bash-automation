#!/bin/bash
FILE="$1"
if [ -z "$FILE" ]; then
	echo "please provide a filename"
	exit 2
fi

if [ -f "$FILE" ]; then
	echo "File exist"
	exit 0
else
	echo "File not found"
	exit 1
fi


#!/bin/bash
FILE= "$1"
if [ -z "$FILE" ]; then
	echo "provide your file name"
	exit 2
fi

if [ -f "$FILE" ]; then
	echo "File exist"
	exit 0
else
	echo "file not found"
	exit 1
fi


