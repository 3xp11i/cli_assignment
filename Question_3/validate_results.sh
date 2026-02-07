#!/bin/bash

if [ ! -f "marks.txt" ]; then
    echo "Error: marks.txt not found."
    exit 1
fi

passed_all=0
failed_exactly_one=0
passed_all_list=""
failed_one_list=""

while IFS=',' read -r rollno name marks1 marks2 marks3; do
    rollno=$(echo "$rollno" | xargs)
    name=$(echo "$name" | xargs)
    marks1=$(echo "$marks1" | xargs)
    marks2=$(echo "$marks2" | xargs)
    marks3=$(echo "$marks3" | xargs)
    
    if [ "$rollno" = "RollNo" ] || [ -z "$rollno" ]; then
        continue
    fi
    
    failed_count=0
    
    if [ "$marks1" -lt 33 ]; then
        ((failed_count++))
    fi
    
    if [ "$marks2" -lt 33 ]; then
        ((failed_count++))
    fi
    
    if [ "$marks3" -lt 33 ]; then
        ((failed_count++))
    fi
    
    if [ $failed_count -eq 0 ]; then
        ((passed_all++))
        passed_all_list+="$rollno - $name (Marks: $marks1, $marks2, $marks3)\n"
    elif [ $failed_count -eq 1 ]; then
        ((failed_exactly_one++))
        failed_one_list+="$rollno - $name (Marks: $marks1, $marks2, $marks3)\n"
    fi
done < marks.txt

echo "=========================================="
echo "STUDENT RESULTS ANALYSIS"
echo "=========================================="
echo ""

echo "Students who FAILED in EXACTLY ONE subject:"
echo "----------------------------------------"
if [ $failed_exactly_one -gt 0 ]; then
    echo -e "$failed_one_list"
else
    echo "No students failed in one subject."
fi
echo ""

echo "Students who PASSED in ALL subjects:"
echo "------------------------------------"
if [ $passed_all -gt 0 ]; then
    echo -e "$passed_all_list"
else
    echo "No students passed all."
fi
echo ""

echo "=========================================="
echo "SUMMARY"
echo "=========================================="
echo "Failed in one subject: $failed_exactly_one"
echo "Passed in all: $passed_all"
echo "=========================================="

exit 0
