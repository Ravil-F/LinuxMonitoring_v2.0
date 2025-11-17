#!/bin/bash

. ./start_program.sh

if [ "$#" -ne 1 ]; then
    echo "Expected exactly one parameter"
    exit 1
elif [[ ! "$1" =~ ^[1-4]$ ]]; then
    echo "Not number. Corrently use $0 <1|2|3|4>"
    exit 1
fi

start "$1"