#!/bin/bash

function third_method {
    read -p "Enter the mask for deleting the dir/files:" mask

    if [ -z "$mask" ]; then
        echo "incorrect input"
        exit 1
    fi

    find "../02/" -mindepth 1 -name "$mask" -exec rm -rf {} \; 2>/dev/null
}