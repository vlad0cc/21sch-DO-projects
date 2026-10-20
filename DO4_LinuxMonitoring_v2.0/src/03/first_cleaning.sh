#!/bin/bash

function first_method {
    read -p "Enter path to log file: " log_file

    if [[ ! -f "$log_file" ]]; then
        echo "incorrect input"
        exit 1
    fi

    base_dir=$(dirname "$(realpath "$log_file")")

    grep 'dir' "$log_file" | while read -r line; do
        path=$(echo "$line" | awk -F ',' '{gsub(/"/, "", $1); print $1}')
        full_path="${base_dir}/${path}"

        if [[ -d "$full_path" ]]; then
            rm -rf "$full_path"
        fi
    done
}