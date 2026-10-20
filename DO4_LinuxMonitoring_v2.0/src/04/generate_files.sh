#!/bin/bash

source ./generate_agent.sh
source ./generate_ip.sh
source ./generate_code.sh
source ./generate_method.sh
source ./generate_url.sh

function generate_files {
    for ((i=0; i<5; i++)); do
        touch "access_$((i+1)).log"
        count_logs=$(( 100 + RANDOM % 900 ))
        date=$(date -d "+${i} days" "+%d/%b/%Y")
        for ((j=0; j<count_logs; j++)); do
            hour=$(( RANDOM % 24 ))
            minute=$(( RANDOM % 60 ))
            second=$(( RANDOM % 60 ))

            printf -v hour_str "%02d" "$hour"
            printf -v minute_str "%02d" "$minute"
            printf -v second_str "%02d" "$second"

            bytes=$(( 1 + RANDOM % 2048 ))

            echo "$(generate_ip) - - [$date:$hour_str:$minute_str:$second_str +0000] \"$(generate_method) /$(generate_page) HTTP/1.1\" $(generate_code) $bytes \"$(generate_url)\" \"$(generate_agent)\"" >> "access_$((i+1)).log"
        done
        sort -t '[' -k2,2 -o "access_$((i+1)).log" "access_$((i+1)).log"
    done
}