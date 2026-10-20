#!/bin/bash

source ./generate_files.sh

if [ $# -ne 0 ]; then
    echo "incorrect input"
    exit 1
fi

generate_files