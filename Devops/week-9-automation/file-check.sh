#!/bin/bash

MISSING=0

if [ -f "$FILE"]; then
	echo "$FILE exists"
else
	echo "Missing file: $FILE"
	MISSING=1
fi

if [ "$MISSING" -eq 0 ]; then
	echo "Ready for Deployment"
	exit 0
else
	echo "Deployment blocked"
	exit 1
fi

