#!/bin/bash

if [ ! -f "input.txt" ]; then
    echo "Error: input.txt not found."
    exit 1
fi

echo "Text Metrics:"
echo "============"
echo ""

WORDS=$(cat input.txt | tr '[:upper:]' '[:lower:]' | tr -cs '[:alpha:]' '\n' | grep -v '^$')

TOTAL_WORDS=$(echo "$WORDS" | wc -l)

LONGEST=$(echo "$WORDS" | sort -r | head -1)
LONGEST_LENGTH=${#LONGEST}

SHORTEST=$(echo "$WORDS" | sort | head -1)
SHORTEST_LENGTH=${#SHORTEST}

TOTAL_CHARS=$(echo "$WORDS" | tr -d '\n' | wc -c)
if [ "$TOTAL_WORDS" -gt 0 ]; then
    AVERAGE=$((TOTAL_CHARS * 100 / TOTAL_WORDS))
    AVERAGE_INT=$((AVERAGE / 100))
    AVERAGE_DEC=$((AVERAGE % 100))
    AVERAGE="${AVERAGE_INT}.${AVERAGE_DEC}"
else
    AVERAGE=0
fi

UNIQUE_WORDS=$(echo "$WORDS" | sort -u | wc -l)

echo "Longest: '$LONGEST' ($LONGEST_LENGTH)"
echo "Shortest: '$SHORTEST' ($SHORTEST_LENGTH)"
echo "Average length: $AVERAGE"
echo "Unique words: $UNIQUE_WORDS"
echo ""
echo "Total words: $TOTAL_WORDS"

exit 0
