#!/bin/bash

function generate_method {
    data=("GET" "POST" "PUT" "PATCH" "DELETE")

    random_index=$(( $RANDOM % ${#data[@]} ))
    echo ${data[$random_index]}
}