#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Error: Please provide exactly one argument."
    exit 1
fi

PATH_ARG=$1

if [ ! -e "$PATH_ARG" ]; then
    echo "Error: Path '$PATH_ARG' does not exist."
    exit 1
fi

if [ -f "$PATH_ARG" ]; then
    echo "Analysis of FILE: $PATH_ARG"
    echo "================================"
    echo "Number of lines: $(wc -l < "$PATH_ARG")"
    echo "Number of words: $(wc -w < "$PATH_ARG")"
    echo "Number of characters: $(wc -c < "$PATH_ARG")"
    
elif [ -d "$PATH_ARG" ]; then
    echo "Analysis of DIRECTORY: $PATH_ARG"
    echo "================================"
    echo "Total number of files: $(find "$PATH_ARG" -type f | wc -l)"
    echo "Number of .txt files: $(find "$PATH_ARG" -type f -name "*.txt" | wc -l)"
else
    echo "Error: Path is neither a file nor a directory."
    exit 1
fi

exit 0
