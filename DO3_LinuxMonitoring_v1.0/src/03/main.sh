#!/bin/bash

source ./info.sh

if [ $# -ne 4 ]; then
    echo "incorrect input"
    exit 1
fi

for arg in "$@"; do
    if ! [[ "$arg" =~ ^[1-6]$ ]]; then
        echo "incorrect input"
        exit 1
    fi
done

# Проверка совпадения цветов
if [ $1 -eq $2 ] || [ $3 -eq $4 ]; then
    echo "incorrect input"
    exit 1
fi

set_colors "$1" "$2" "$3" "$4"

print_info