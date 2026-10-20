#!/bin/bash

source ./create.sh

TIME_START=$(date +"%Y-%m-%d %H:%M:%S")

if [[ $pwd =~ /bin(/|$) || $pwd =~ /sbin(/|$) ]]; then
    echo "incorrect input"
    exit 1
fi

if [ $# -ne 3 ]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$1" =~ ^[a-z]{1,7}$ ]]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$2" =~ ^[a-z]{1,7}\.[a-z]{1,3}$ ]]; then
    echo "incorrect input"
    exit 1
fi

len_size_file=$(echo -n "$3" | wc -c)   

if [[ ${3:0:len_size_file-2} -gt 100 ]]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "${3:$(($len_size_file-2)):$len_size_file}" =~ [Mm][Bb] ]]; then
    echo "incorrect input"
    exit 1
fi

create_folders_files "$1" "$2" "$3"

echo $TIME_START >> ./log_file.log
TIME_END=$(date +"%Y-%m-%d %H:%M:%S")
echo "$TIME_END" >> ./log_file.log

echo "Script execution time: $(( $(date -d "$TIME_END" +%s) - $(date -d "$TIME_START" +%s) )) seconds" >> ./log_file.log