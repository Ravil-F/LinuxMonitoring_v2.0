#!/bin/bash

function start(){
    local number=$1
    
    case "$number" in
    1)
        sortCode
        ;;
    2)  
        uniqueIP
        ;;
    3)
        errorRequest
        ;;
    4) 
        uniqErrorRequest
        ;;
    *)
        echo "Not request"
        exit 1
    esac
}

function sortCode(){
    echo "Sortcode"
    for ((i=0; i<5; i++)); do
        local file_name="../04/log_$i.log"
        if [[ -f "$file_name" ]]; then
            if [[ -s "$file_name" ]]; then
                awk '{print $9, ">>", $0}' "$file_name" | sort > "sort_log_$i.log"
            else
                echo "$file_name is null"
            fi
        else
            echo "$file_name is not exist"
        fi
    done
}

function uniqueIP(){
    echo "unique IP"
    for ((i=0; i<5; i++)); do
        local file_name="../04/log_$i.log"
        if [[ -f "$file_name" ]]; then
            if [[ -s "$file_name" ]]; then
                awk '{print $1}' "$file_name" | uniq > "uniq_log_$i.log"
            else
                echo "$file_name is null"
            fi
        else
            echo "$file_name is not exist"
        fi
    done
}

function errorRequest(){
    echo "Requests with errors"
    for ((i=0; i<5; i++)); do
        local file_name="../04/log_$i.log"
        if [[ -f "$file_name" ]]; then
            if [[ -s "$file_name" ]]; then
                awk '$9 ~ /^(4|5)[0-9][0-9]/{print $0}' "$file_name" > "error_log_$i.log"
            else
                echo "$file_name is null"
            fi
        else
            echo "$file_name is not exist"
        fi
    done
}

function uniqErrorRequest(){
    echo "unique IP | Requests with errors"
    for ((i=0; i<5; i++)); do
        local file_name="../04/log_$i.log"
        if [[ -f "$file_name" ]]; then
            if [[ -s "$file_name" ]]; then
                awk '$9 ~ /^(4|5)[0-9][0-9]/{print $1}' "$file_name" | uniq > "unig_error_log_$i.log"
            else
                echo "$file_name is null"
            fi
        else
            echo "$file_name is not exist"
        fi
    done
}