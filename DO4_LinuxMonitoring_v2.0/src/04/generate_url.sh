#!/bin/bash

function generate_url {

    domain2=("com" "org" "ru" "kz" "net")

    url_length=$(( 6 + $RANDOM % 15 ))
    html_length=$(( 8 + $RANDOM % 8 ))
    random_index=$(( $RANDOM % ${#domain2[@]} ))

    domain1=$(LC_ALL=C tr -dc 'a-zA-Z' </dev/urandom | fold -w "$url_length" | head -n 1)
    page=$(LC_ALL=C tr -dc 'a-zA-Z' </dev/urandom | fold -w "$html_length" | head -n 1)

    url="https://${domain1}.${domain2[$random_index]}/"
    echo "$url"
}

function generate_page {

    html_length=$(( 8 + $RANDOM % 8 ))

    page=$(LC_ALL=C tr -dc 'a-zA-Z' </dev/urandom | fold -w "$html_length" | head -n 1)

    page1="${page}.html"
    echo "$page1"
}