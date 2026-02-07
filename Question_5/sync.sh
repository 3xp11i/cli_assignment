#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Error: Provide two directory paths."
    echo "Usage: $0 <dirA> <dirB>"
    exit 1
fi

DIR_A=$1
DIR_B=$2

if [ ! -d "$DIR_A" ]; then
    echo "Error: '$DIR_A' not a directory."
    exit 1
fi

if [ ! -d "$DIR_B" ]; then
    echo "Error: '$DIR_B' not a directory."
    exit 1
fi

echo "Directory Comparison"
echo "===================="
echo "Directory A: $DIR_A"
echo "Directory B: $DIR_B"
echo ""

FILES_A=$(find "$DIR_A" -maxdepth 1 -type f -exec basename {} \; | sort)
FILES_B=$(find "$DIR_B" -maxdepth 1 -type f -exec basename {} \; | sort)

echo "Only in A:"
echo "=========="
while IFS= read -r file; do
    if [ -n "$file" ] && [ ! -f "$DIR_B/$file" ]; then
        echo "  $file"
    fi
done <<< "$FILES_A"
echo ""

echo "Only in B:"
echo "=========="
while IFS= read -r file; do
    if [ -n "$file" ] && [ ! -f "$DIR_A/$file" ]; then
        echo "  $file"
    fi
done <<< "$FILES_B"
echo ""

echo "Content Comparison:"
echo "=================="
while IFS= read -r file; do
    if [ -n "$file" ] && [ -f "$DIR_B/$file" ]; then
        if cmp -s "$DIR_A/$file" "$DIR_B/$file"; then
            echo "  $file - SAME"
        else
            echo "  $file - DIFFERENT"
        fi
    fi
done <<< "$FILES_A"
echo ""

echo "Done. No files modified."

exit 0
