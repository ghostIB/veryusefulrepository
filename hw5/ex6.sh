#!/bin/bash
read -r -p "Enter a sentence: " -a words
result=""
for word in "${words[@]}"; do
    result="$word $result"
done
echo "${result% }"
