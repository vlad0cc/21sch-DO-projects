#!/bin/bash

source ./support_func.sh

if [ $# -ne 1 ]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$1" =~ ^[1-4]+$ ]]; then
    echo "incorrect input"
    exit 1
fi

case "$1" in
    "1")
        code_sort;;
    "2")
        uniq_ip;;
    "3")
        error_code;;
    "4")
        uniq_ip_with_error_code;;
esac