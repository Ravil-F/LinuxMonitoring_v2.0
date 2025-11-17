#!/bin/bash

function fixParam() {
    if oneParam "$1"; then
       echo "One param: Not absolut direction"
       return 1
    fi

    if ! numberParam "$2"; then
        echo "Two param: Not valud numberic value"
        return 1
    fi

    if ! threeParam "$3"; then
        echo "Three param: not valid name or lenght"
        return 1
    fi

    if ! numberParam "$4"; then
        echo "Four param: Not valud numberic value"
        return 1
    fi

    if ! fiveParam "$5"; then
        echo "Five param: Not valud file name"
        return 1
    fi

    if ! sixParam "$6"; then
        echo "Six param: Not valud size file"
        return 1
    fi
}


function oneParam() {
    if [[ "$(realpath -- "$1")" != "$1" ]]; then
        return 0
    else 
        return 1
    fi    
}

function numberParam() {
    if [[ "$1" =~ ^[0-9]+$ ]]; then
        return 0
    else
        return 1
    fi
}

function threeParam() {
    if [[ "$1" =~ ^[a-zA-Z]+$ ]] && [ "${#1}" -le 7 ]; then
        return 0
    else
        return 1
    fi
}

function fiveParam() {
    if [[ "$1" =~ ^([[:alpha:]]{1,7})\.([[:alpha:]]{1,3})$ ]]; then
        file_name="${BASH_REMATCH[1]}"
        extension="${BASH_REMATCH[2]}"
        return 0
    else
        return 1
    fi
}

function sixParam() {
    number="$(echo "$1" | grep -oE '[0-9]+')"
    if [[ -n "$number" ]]; then
        if (( number < 100 )); then
            return 0
        else
            return 1
        fi
    else
        return 1
    fi
}