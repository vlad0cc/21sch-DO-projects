#!/bin/bash

source ./func.sh

if [ $# -ne 1 ]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ -d "$1" ]]; then
    echo "incorrect input"
    exit 1
fi 

script "$1"