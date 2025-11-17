#!/bin/bash

. ./fix_param.sh
. ./header_prog.sh

if [ "$#" -ne 6 ]; then
    echo "Not 6 parametr"
    exit 1
elif fixParam "$@"; then
        start "$@"
fi