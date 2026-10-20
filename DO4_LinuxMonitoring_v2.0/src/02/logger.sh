#!/bin/bash

function log_file {
    local path="$1"
    local type="$2"
    local timestamp="$3"
    local size="$4"
    LOG_FILE="./log_file.log"
    
    if [[ ! -f "$LOG_FILE" ]]; then
        echo "Path,Type,Created Timestamp,Size (kb)" > "$LOG_FILE"
    fi
    
    echo "\"$path\",$type,$timestamp,$size" >> "$LOG_FILE"
}
