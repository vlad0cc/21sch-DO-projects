#!/bin/bash

source ./info.sh

defaultBackground=1
defaultFont=6

if [ $# -ne 0 ]; then
    echo "incorrect input"
    exit 1
fi

declare -a DEFAULT=(0 0 0 0)

exec 0< config.txt
count=1

while IFS='=' read -r key value || [[ -n "$key" ]]; do
    LINE=$(tr -d -c '1-6' <<< "$value")

    if [ -z "$LINE" ]; then
        if (($count % 2 == 0)); then
            LINE=$defaultFont
        else
            LINE=$defaultBackground
        fi
        DEFAULT[$((count-1))]=1
    fi

    if ! [[ "$LINE" =~ ^[1-6]$ ]]; then
        echo "incorrect input"
        exit 1
    fi

    declare "LINE$count=$LINE"
    count=$(( $count + 1 ))

done

if [ $LINE1 -eq $LINE2 ] || [ $LINE3 -eq $LINE4 ]; then
    echo "incorrect input"
    exit 1
fi

set_colors "$LINE1" "$LINE2" "$LINE3" "$LINE4"

print_info

print_config "$DEFAULT"