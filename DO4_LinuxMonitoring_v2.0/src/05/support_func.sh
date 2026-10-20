#!/bin/bash

function code_sort {
    grep -h '' ../04/*.log | sort -k9,9n
}

function uniq_ip {
    awk '{print $1}' ../04/*.log | sort -u
}

function error_code {
    awk '$9 ~ /^[45][0-9]{2}$/ {print}' ../04/*.log
}

function uniq_ip_with_error_code {
    awk '$9 ~ /^[45][0-9]{2}$/ {print $1}' ../04/*.log | sort -u
}