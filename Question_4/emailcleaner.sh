#!/bin/bash

if [ ! -f "emails.txt" ]; then
    echo "Error: emails.txt not found."
    exit 1
fi

VALID_PATTERN="^[a-zA-Z0-9]+@[a-zA-Z]+\.com$"

> valid.txt
> invalid.txt

while IFS= read -r email; do
    if [ -z "$email" ]; then
        continue
    fi
    
    email=$(echo "$email" | xargs)
    
    if [[ $email =~ $VALID_PATTERN ]]; then
        echo "$email" >> valid.txt
    else
        echo "$email" >> invalid.txt
    fi
done < emails.txt

sort -u valid.txt -o valid.txt

echo "Email cleaning completed."
echo "Valid emails: valid.txt"
echo "Invalid emails: invalid.txt"
echo ""
echo "Statistics:"
echo "Valid (unique): $(wc -l < valid.txt)"
echo "Invalid: $(wc -l < invalid.txt)"

exit 0
