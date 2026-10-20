#!/bin/bash

function second_method {
    read -p "Enter start time (YYYY-MM-DD HH:MM): " start_time
    read -p "Enter end time (YYYY-MM-DD HH:MM): " end_time

    if ! date -d "$start_time" +%s &>/dev/null || ! date -d "$end_time" +%s &>/dev/null; then
        echo "incorrect input"
        exit 1
    fi

    find "../02/" -mindepth 1 -type d -newermt "$start_time" ! -newermt "$end_time" -exec rm -rf {} \; 2>/dev/null
}