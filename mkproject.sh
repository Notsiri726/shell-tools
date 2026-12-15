#!/usr/bin/env bash

set -euo pipefail

#usage function 
usage() {
echo "Usage: $0 <project-name> [parent-folder]" >&2
}
#checking for valid number of args 
if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
	usage
	exit 1

fi
#creating parent and file variables
name="$1" 
parent="${2:-.}"

#checking for valid file and parent folder name
if [[ ! "$name" =~ ^[a-z][a-z0-9_-]{0,49}$ ]]; then
	echo "Error: invalid project name '$name'." >&2
	usage
	exit 1
fi

#checking if parent folder exist
if [ ! -d "$parent" ]; then
	echo "Error: parent folder '$parent' does not exist." >&2
	exit 1
fi

#restricting write  permission in the parent folder
if [ ! -w "$parent" ]; then
	echo "Error: no permission to write in '$parent'." >&2
	exit 1
fi

#setting parent as the target
target="$parent/$name"
if [ -e "$target" ]; then
	echo "Error: '$target' already exists. Nothing was changed." >&2
	exit 1

fi

package="${name//-/_}"

mkdir -p "$target/src/$package" "$target/tests" "$target/docs"

touch "$target/src/$package/__init__.py" "$target/tests/__init__.py"

printf '# %s\n' "$name" > "$target/README.md"

printf '%s\n' ".venv/" "__pycache__/" "*.pyc" ".env" > "$target/.gitignore" 

echo "Created project '$name' at $target"
find "$target" | sort
