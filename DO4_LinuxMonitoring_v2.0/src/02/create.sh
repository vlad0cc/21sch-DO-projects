#!/bin/bash

source ./logger.sh
source ./check_space.sh

function create_folders_files {
    abc=( )
    local name=( )
    count_folders=$((1+ $RANDOM % 100))
    echo $count_folders
    date=$(date "+%d%m%y")
    local result=""

    for ((i=0; i<${#1}; i++)); do
        abc+=("${1:i:1}")
        name+=("${1:i:1}")
    done

    if [ "${#name[@]}" -ge "4" ]; then

        for element in "${name[@]}"; do
            result+="$element"
        done

        if check_space; then
            new_dir="$result"_"$date"
            echo $new_dir
            mkdir "$new_dir"
            time_dir=$(date +"%Y-%m-%d %H:%M:%S")
            log_file "$new_dir" "dir" "$time_dir" "0"
            create_files "$2" "$3" "$new_dir"
            result=""
            count_folders=$((count_folders-1))
        else 
            count_folders=0
            echo "No space left"
        fi
    fi

    while [ "$count_folders" -ne 0 ]
    do
        for ((i=0; i<"${#name[@]}"; i++)); do
            local completed=true
            name[$i]+=${abc[$i]}

            for element in "${name[@]}"; do
                result+="$element"
            done

            if [ "${#result}" -ge "4" ]; then

                if [[ "${#result}" -eq 249 ]]; then
                    completed=false
                    result=""
                    break
                fi

                if ! check_space; then
                    new_dir="$result"_"$date"
                    echo $new_dir
                    mkdir "$new_dir"
                    time_dir=$(date +"%Y-%m-%d %H:%M:%S")
                    log_file "$new_dir" "dir" "$time_dir" "0"
                    create_files "$2" "$3" "$new_dir"
                    result=""
                    count_folders=$((count_folders-1))
                else
                    echo "No space left"
                    count_folders=0
                    break
                fi

                if [ "$count_folders" -eq 0 ]; then
                    break
                fi
            else
                result=""
            fi
        done

        if [[ "$completed" == false ]]; then

            abc=( )
            local name=( )

            for ((i=0; i<${#1}; i++)); do
                abc+=("${1:i:1}")
                name+=("${1:i:1}")
            done

            local first_chat="${1:0:1}"
            name=("$first_chat" "${name[@]}")

            if [ "${#name[@]}" -ge "4" ]; then
                for element in "${name[@]}"; do
                    result+="$element"
                done
                if check_space; then
                    new_dir="$result"_"$date"
                    echo $new_dir
                    mkdir "$new_dir"
                    time_dir=$(date +"%Y-%m-%d %H:%M:%S")
                    log_file "$new_dir" "dir" "$time_dir" "0"
                    create_files "$2" "$3" "$new_dir"
                    result=""
                    count_folders=$((count_folders-1))
                else 
                    echo "No space left"
                    count_folders=0
                fi
            fi

        fi
    done
}

function create_files {
    abc_name=( )
    abc_extension=( )
    local name=( )
    extension=( )
    IFS='.' read -r abc_name_str abc_extension_str <<< "$1"
    count_files=$RANDOM
    echo $count_files
    file_size=${2::-2}
    echo $file_size
    date=$(date "+%d%m%y")
    local result=""

    for ((i=0; i<${#abc_name_str}; i++)); do
        abc_name+=("${abc_name_str:i:1}")
        name+=("${abc_name_str:i:1}")
    done

    for ((i=0; i<${#abc_extension_str}; i++)); do
        abc_extension+=("${abc_extension_str:i:1}")
        extension+=("${abc_extension_str:i:1}")
    done

    if [ "${#name[@]}" -ge "4" ]; then

        for element in "${name[@]}"; do
            result_name+="$element"
        done

        for element in "${extension[@]}"; do
            result_extension+="$element"
        done

        result=$result_name"_"$date"."$result_extension

        if ! check_space; then
            echo $result
            new_file="$3/$result"
            touch $new_file
            time_file=$(date +"%Y-%m-%d %H:%M:%S")
            dd if=/dev/zero of=$new_file bs=$((1024*1024)) count=$file_size
            log_file "$new_file" "file" "$time_file" "$file_size"
            result_name=""
            result_extension=""
            result=""
            count_files=$((count_files-1))
        else 
            count_files=0
            echo "No space left"
        fi
    fi

    count_name=0
    count_extension=0
    declare flag_ml=0

    while [ "$count_files" -ne 0 ] 
    do
        if (( count_files % 2 == 0 || flag_ml == 1 )); then

            echo $flag_ml

            if (( flag_ml == 1 )); then
                flag_ml=0
            fi

            for ((i=$((count_name%${#abc_name_str})); i<"${#name[@]}"; i++)); do
                local completed=true
                name[$i]+=${abc_name[$i]}

                for element in "${name[@]}"; do
                    result_name+="$element"
                done

                for element in "${extension[@]}"; do
                    result_extension+="$element"
                done

                result=$result_name"_"$date"."$result_extension

                if [ "${#result_name}" -ge "4" ]; then

                    if ! check_space; then
                        if [[ "${#result}" -eq 249 ]]; then
                            completed=false
                            result_name=""
                            result_extension=""
                            result=""
                            break
                        fi
                        echo $result
                        new_file="$3/$result"
                        touch $new_file
                        dd if=/dev/zero of=$new_file bs=$((1024*1024)) count=$file_size
                        time_file=$(date +"%Y-%m-%d %H:%M:%S")
                        log_file "$new_file" "file" "$time_file" "$file_size"
                        result_name=""
                        result_extension=""
                        result=""
                        count_files=$((count_files-1))
                        count_name=$((count_name+1))
                        break
                    else
                        echo "No space left"
                        count_files=0
                        break
                    fi

                else
                    result_name=""
                    result_extension=""
                    result=""
                fi

            done
        else
            for ((i=$((count_extension%${#abc_extension_str})); i<"${#extension[@]}"; i++)); do
                completed=true
                extension[$i]+=${abc_extension[$i]}

                for element in "${name[@]}"; do
                    result_name+="$element"
                done

                for element in "${extension[@]}"; do
                    result_extension+="$element"
                done

                result=$result_name"_"$date"."$result_extension

                if [ "${#result_name}" -ge "4" ]; then

                    if ! check_space; then
                        if [[ "${#result}" -eq 249 ]]; then
                            completed=false
                            result_name=""
                            result_extension=""
                            result=""
                            break
                        fi
                        echo $result
                        new_file="$3/$result"
                        touch $new_file
                        dd if=/dev/zero of=$new_file bs=$((1024*1024)) count=$file_size
                        time_file=$(date +"%Y-%m-%d %H:%M:%S")
                        log_file "$new_file" "file" "$time_file" "$file_size"
                        result_name=""
                        result_extension=""
                        result=""
                        count_files=$((count_files-1))
                        count_extension=$((count_extension+1))
                        break
                    else
                        echo "No space left"
                        count_files=0
                        break
                    fi

                else
                    result_name=""
                    result_extension=""
                    result=""
                    flag_ml=1
                    break
                fi
                
            done
        fi

        if [[ "$completed" == false ]]; then

            abc_name=( )
            abc_extension=( )
            name=( )
            extension=( )

            for ((i=0; i<${#abc_name_str}; i++)); do
                abc_name+=("${abc_name_str:i:1}")
                name+=("${abc_name_str:i:1}")
            done

            for ((i=0; i<${#abc_extension_str}; i++)); do
                abc_extension+=("${abc_extension_str:i:1}")
                extension+=("${abc_extension_str:i:1}")
            done

            local first_chat="${1:0:1}"
            name=("$first_chat" "${name[@]}")

            if [ "${#name[@]}" -ge "4" ]; then

                for element in "${name[@]}"; do
                    result_name+="$element"
                done

                for element in "${extension[@]}"; do
                    result_extension+="$element"
                done

                result=$result_name"_"$date"."$result_extension

                if ! check_space; then
                    echo $result
                    new_file="$3/$result"
                    touch $new_file
                    dd if=/dev/zero of=$new_file bs=$((1024*1024)) count=$file_size
                    time_file=$(date +"%Y-%m-%d %H:%M:%S")
                    log_file "$new_file" "file" "$time_file" "$file_size"
                    result_name=""
                    result_extension=""
                    result=""
                    count_files=$((count_files-1))
                else 
                    count_files=0
                    echo "No space left"
                fi
            fi

        fi
    done
}

