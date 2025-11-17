#!/bin/bash

. ./fix_param.sh
. ./header_prog.sh

if [ "$#" -ne 3 ]; then
    echo "Not 3 parametr"
    exit 1
elif fixParam "$@"; then
        start "$@"
fi