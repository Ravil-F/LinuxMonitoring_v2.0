#!/bin/bash

. ./clean_prog.sh 

if [ "$#" -lt 1 ]; then
    echo "Usage: $0 <method> [parameters]"
    echo "Methods:"
    echo "  1 <log_file>    - Clean by log file"
    echo "  2 - Clean by date/time (interactive if no times provided)"
    echo "  3 <name_mask>   - Clean by name mask (e.g., az_021121)"
    exit 1
fi

clean_method=$1
shift

case "$clean_method" in
    1)
        if [[ "$#" -ne 1 ]]; then
            echo "The log file path was not specified correctly"
            echo "Correctly: $0 1 <path log-file>"
            exit 1
        else
            cleanLog "$1"    
        fi
        ;;
    2)
        cleanDateTime
        ;;
    3)
        if [[ "$#" -ne 1 ]]; then
            echo "Name mask not specified"
            echo "Correctly: $0 3 <mask name> - Clean by name mask (e.g., az_021121)" 
            exit 1
        else
            cleanMask "$1"    
        fi
        ;;
    *)
        echo "Incorrect method for removal"
        exit 1
        ;;
esac