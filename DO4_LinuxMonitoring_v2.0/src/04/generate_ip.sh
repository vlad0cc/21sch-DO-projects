#!/bin/bash

function generate_ip {
    local i=0
    local ip=""
    while [ "$i" -ne 4 ]
    do
        if [ $i -eq 0 ]; then
            num=$(( 1 + $RANDOM % 255 ))
        else
            num=$(($RANDOM % 256))
        fi
        ip+=$num
        if [ $i -ne 3 ]; then
            ip+="."
        fi
        i=$(($i+1))
    done

    echo $ip
}