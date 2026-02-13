#!/bin/bash

score=0

echo "Compiling..."
gcc rr.c -o rr 2>/dev/null

if [ ! -f rr ]; then
    echo "Compilation failed"
    exit 1
fi

run_test () {
    input=$1
    expected=$2
    points=$3

    ./rr < $input > student_out.txt

    diff -w student_out.txt $expected > /dev/null

    if [ $? -eq 0 ]; then
        echo "Passed $input (+$points)"
        score=$((score + points))
    else
        echo "Failed $input"
    fi
}

run_test tests/input1.txt tests/output1.txt 10
run_test tests/input2.txt tests/output2.txt 15
run_test tests/input3.txt tests/output3.txt 20
run_test tests/input4.txt tests/output4.txt 25
run_test tests/input5.txt tests/output5.txt 30

echo "Total Score: $score / 100"
