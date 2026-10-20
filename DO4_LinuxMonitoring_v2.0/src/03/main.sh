#!/bin/bash

source ./first_cleaning.sh
source ./second_cleaning.sh
source ./third_cleaning.sh

if [ $# -ne 1 ]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$1" =~ ^[1-3]$ ]]; then
    echo "incorrect input"
    exit 1
fi

case $1 in
	1) first_method;;
	2) second_method;;
	3) third_method;;
esac