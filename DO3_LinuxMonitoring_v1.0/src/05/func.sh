#!/bin/bash

function total_folders {
    total_folders=$(($(find $1 -type d | wc -l) - 1))
    echo "Total number of folders (including all nested ones) =" $total_folders
}


function top_5_folders {
    echo -e "TOP 5 folders of maximum size arranged in descending order (path and size):"
    du -h -d 1 "$1" | 
    awk -v target="$1" '$2 != target' | 
    sort -hr | 
    head -n 5 | 
    awk '{print NR " - " $2 ", " $1}'
}

function total_files {
    echo "Total numbers of files =" $(find $1 -type f | wc -l)
}

function conf_files {
    echo "Number of:"
    echo "Configuration files (with the .conf extension) =" $(find $1 -type f -name "*.conf" | wc -l)
    echo "Text files =" $(find $1 -type f -name "*.txt" | wc -l)
    echo "Executable files =" $(find $1 -type f -name "*.sh" | wc -l)
    echo "Log files (with the extension .log) =" $(find $1 -type f -name "*.log" | wc -l)
    echo "Archive files =" $(find $1 -type f -name "*.zip"| wc -l)
    echo "Symbolic links =" $(find $1 -type l | wc -l)
}

function top_10_files {
    echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"
    
    top10Files="$(find $1 -type f -exec du -h {} + | sort -hr | head -10 | awk '{print $2}')"
    top10FilesSize="$(find $1 -type f -exec du -h {} + | sort -hr | head -10 | awk '{print $1}')"
    nameFP=($top10Files)
    nameFS=($top10FilesSize)

    for (( i = 0; i < ${#nameFP[@]}; i++ )); do
        printf "%d - " "$((i + 1))"
        printf "${nameFP[$i]}, "
        printf "${nameFS[$i]}, "
        printf "${nameFP[$i]##*.}\n"
    done
}

function top_10_sh {
    echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
    
    top10Files="$(find $1 -type f -name "*.sh" -exec du -h {} + | sort -hr | head -10 | awk '{print $2}')"
    top10FilesSize="$(find $1 -type f -name "*.sh" -exec du -h {} + | sort -hr | head -10 | awk '{print $1}')"
    top10FilesHash="$(find $1 -type f -name "*.sh" -exec du -h {} + | sort -hr | head -10 | awk '{print $2}')"
    nameFP=($top10Files)
    nameFS=($top10FilesSize)
    nameFH=($top10FilesHash)

    for (( i = 0; i < ${#nameFP[@]}; i++ )); do
        printf "%d - " "$((i + 1))"
        printf "${nameFP[$i]}, "
        printf "${nameFS[$i]}, "
        printf "$(md5sum ${nameFH[$i]} | awk '{print $1}')\n"
    done
}

function script {
    START_TIME=$(date +%s)
    total_folders "$1"
    echo
    top_5_folders "$1"
    echo
    total_files "$1"
    echo
    conf_files "$1"
    echo
    top_10_files "$1"
    echo
    top_10_sh "$1"
    echo
    END_TIME=$(date +%s)
    difference=$(( $END_TIME - $START_TIME ))
    echo "Script execution time (in seconds) =" $difference "seconds"
}