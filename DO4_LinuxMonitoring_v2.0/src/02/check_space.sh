#!/bin/bash

function check_space {
    space_left=$(df / | tail +2 | awk '{printf("%d", $4)}')
        if [[ $space_left -le 1048576 ]]; then
            flag=0
        else
            flag=1
        fi
    return $flag
}