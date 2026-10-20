#!/bin/bash

function generate_agent {
    platforms=(
    "Windows NT 10.0; Win64; x64"
    "Windows NT 6.3; Win64; x64"
    "Macintosh; Intel Mac OS X 10_15_7"
    "X11; Linux x86_64"
    "iPhone; CPU iPhone OS 14_7_1 like Mac OS X"
    "Android 12; SM-G991B"
    )

    browsers=(
    "Chrome/114.0.0.0"
    "Firefox/116.0"
    "Safari/537.36"
    "Edg/115.0.1901.200"
    "OPR/101.0.4843.99"
    )

    engines=(
    "AppleWebKit/537.36 (KHTML, like Gecko)"
    "Gecko/20100101"
    "AppleWebKit/605.1.15 (KHTML, like Gecko)"
    )

    extras=(
    "Mobile"
    "Tablet"
    ""
    )

    random_index_platform=$(( RANDOM % ${#platforms[@]} ))
    random_index_browser=$(( RANDOM % ${#browsers[@]} ))
    random_index_engine=$(( RANDOM % ${#engines[@]} ))
    random_index_extra=$(( RANDOM % ${#extras[@]} ))

    case "${browsers[$random_index_browser]}" in
        Chrome|Edg|OPR)
            user_agent="Mozilla/5.0 (${platforms[$random_index_platform]}) ${engines[$random_index_engine]} ${browsers[$random_index_browser]} Safari/537.36 ${extras[$random_index_extra]}"
            ;;
        Firefox)
            user_agent="Mozilla/5.0 (${platforms[$random_index_platform]}; rv:109.0) ${engines[$random_index_engine]} ${browsers[$random_index_browser]} ${extras[$random_index_extra]}"
            ;;
        Safari)
            user_agent="Mozilla/5.0 (${platforms[$random_index_platform]}) ${engines[$random_index_engine]} Version/15.0 ${browsers[$random_index_browser]} ${extras[$random_index_extra]}"
            ;;
        *)
            user_agent="Mozilla/5.0 (${platforms[$random_index_platform]}) ${engines[$random_index_engine]} ${browsers[$random_index_browser]} ${extras[$random_index_extra]}"
            ;;
    esac

    echo "$user_agent"
}
