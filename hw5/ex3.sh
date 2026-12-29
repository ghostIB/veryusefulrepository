#!/bin/bash
read -r -p "File name: " file
if [[ -f "$file" ]]; then
    echo "$file exists"
else
    echo "$file doesn't exist"
fi
