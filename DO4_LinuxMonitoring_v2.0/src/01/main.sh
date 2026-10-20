#!/bin/bash

source ./create.sh

if [ $# -ne 6 ]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ -d "$1" ]]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$2" =~ ^[0-9]+$ ]]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$3" =~ ^[a-z]{1,7}$ ]]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$4" =~ ^[0-9]+$ ]]; then
    echo "incorrect input"
    exit 1
fi

if ! [[ "$5" =~ ^[a-z]{1,7}\.[a-z]{1,3}$ ]]; then
    echo "incorrect input"
    exit 1
fi

len_size_file=$(echo -n "$6" | wc -c)   

if [[ ${6:0:len_size_file-2} -gt 100 ]]; then
    echo "incorrect input1"
    exit 1
fi

if ! [[ "${6:$(($len_size_file-2)):$len_size_file}" =~ [Kk][Bb] ]]; then
    echo "incorrect input1"
    exit 1
fi

create_folders_files "$1" "$2" "$3" "$4" "$5" "$6"