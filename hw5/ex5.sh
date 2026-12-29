#!/bin/bash
if [[ $# -ne 2 ]]; then
    echo "Usage: $0 source destination"
    exit 1
fi
cp -- "$1" "$2" && echo "Copied $1 to $2"
