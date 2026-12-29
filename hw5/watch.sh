#!/bin/bash
dir="$HOME/watch"
mkdir -p "$dir"
while true; do
    for file in "$dir"/*; do
        [[ -f "$file" && "$file" != *.back ]] || continue
        echo "New file: $file"
        cat -- "$file"
        new="$file.back"
        # don't overwrite an older backup
        [[ -e "$new" ]] && new="$file.$(date +%s).back"
        mv -- "$file" "$new"
    done
    sleep 2
done
