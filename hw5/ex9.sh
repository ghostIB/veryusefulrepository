#!/bin/bash
read -r -p "File name: " file
if [[ -f "$file" && -r "$file" ]]; then
    cat -- "$file"
else
    echo "Error: cannot read file '$file'" >&2
    exit 1
fi
