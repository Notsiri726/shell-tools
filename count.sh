#!/usr/bin/env bash

set -euo pipefail

file=$1

if [ "$#" -ne 1 ]; then
	echo "Usage: $0 <file>" >&2
	exit 1

fi
file="$1"

if [ ! -f "$file" ]; then
	echo "Error: '$file' is not a file that exists." >&2
	exit 1
fi
wc -l < "$file"


6

