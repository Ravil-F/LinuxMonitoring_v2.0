#!/bin/bash

function fixParam() {
    if ! oneParam "$1"; then
        echo "One param: not valid name or lenght"
        return 1
    fi

    if ! twoParam "$2"; then
        echo "Two param: Not valud file name"
        return 1
    fi

    if ! threeParam "$3"; then
        echo "Three param: Not valud size file"
        return 1
    fi
}


function oneParam() {
    if [[ "$1" =~ ^[a-zA-Z]+$ ]] && [ "${#1}" -le 7 ]; then
        return 0
    else
        return 1
    fi
}

function twoParam() {
    if [[ "$1" =~ ^([[:alpha:]]{1,7})\.([[:alpha:]]{1,3})$ ]]; then
        file_name="${BASH_REMATCH[1]}"
        extension="${BASH_REMATCH[2]}"
        return 0
    else
        return 1
    fi
}

function threeParam() {
    local size_param="$1"
    if [[ "$size_param" =~ ^([0-9]+)Mb$ ]]; then
        number="${BASH_REMATCH[1]}"
        if (( number <= 100 )); then
            return 0
        else
            return 1
        fi
    else
        return 1
    fi
}