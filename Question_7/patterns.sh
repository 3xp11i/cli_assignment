#!/bin/bash

if [ ! -f "input.txt" ]; then
    echo "Error: input.txt not found."
    exit 1
fi

> vowels.txt
> consonants.txt
> mixed.txt

VOWELS="aeiouAEIOU"

cat input.txt | tr '[:upper:]' '[:lower:]' | tr -cs '[:alpha:]' '\n' | grep -v '^$' | while read -r word; do
    vowel_count=0
    consonant_count=0
    first_char=${word:0:1}
    
    for ((i=0; i<${#word}; i++)); do
        char=${word:$i:1}
        if [[ "$VOWELS" == *"$char"* ]]; then
            ((vowel_count++))
        else
            ((consonant_count++))
        fi
    done
    
    if [ $consonant_count -eq 0 ] && [ $vowel_count -gt 0 ]; then
        echo "$word" >> vowels.txt
    elif [ $vowel_count -eq 0 ] && [ $consonant_count -gt 0 ]; then
        echo "$word" >> consonants.txt
    elif [ $vowel_count -gt 0 ] && [ $consonant_count -gt 0 ]; then
        if [[ "$VOWELS" != *"$first_char"* ]]; then
            echo "$word" >> mixed.txt
        fi
    fi
done

echo "Classification done."
echo "Files: vowels.txt, consonants.txt, mixed.txt"
echo ""
echo "Stats:"
echo "Vowels: $(wc -l < vowels.txt)"
echo "Consonants: $(wc -l < consonants.txt)"
echo "Mixed: $(wc -l < mixed.txt)"

exit 0
