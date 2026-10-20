#!/bin/bash

source ./color.sh

HOSTNAME=$HOSTNAME
TIMEZONE="$(cat /etc/timezone) UTC$(date +"%:::z")"
USER=$USER
OS="$(cat /etc/issue | awk '{print $1" "$2" "$3}' | tr -d '\n')"
DATE="$(date | awk '{print $3" "$2" "$6" "$4}')"
UPTIME="$(uptime -p)"
UPTIME_SEC="$(cat /proc/uptime | awk '{print int ($1)}')"
IP="$(hostname -I)"
MASK="$(ifconfig | grep -m1 inet | awk '{print $4}')"
GATEWAY="$(ip r | grep default | awk '{print $3}')"
RAM_TOTAL="$(free -m | grep Mem: | awk '{printf "%.3f GB\n", $2/1024}')"
RAM_USED="$(free -m | grep Mem: | awk '{printf "%.3f GB\n", $3/1024}')"
RAM_FREE="$(free -m | grep Mem: | awk '{printf "%.3f GB\n", $4/1024}')"
SPACE_ROOT="$(df /root/ | grep /dev/sdc | awk '{printf "%.2f MB\n", $2/1024}')"
SPACE_ROOT_USED="$(df /root/ | grep /dev/sdc | awk '{printf "%.2f MB\n", $3/1024}')"
SPACE_ROOT_FREE="$(df /root/ | grep /dev/sdc | awk '{printf "%.2f MB\n", $4/1024}')"

function set_colors {
    case $1 in
        1) colorBackgroundName=$white_background ;;
        2) colorBackgroundName=$red_background ;;
        3) colorBackgroundName=$green_background ;;
        4) colorBackgroundName=$blue_background ;;
        5) colorBackgroundName=$purple_background ;;
        6) colorBackgroundName=$black_background ;;
    esac

    case $2 in
        1) colorFontName=$white_font ;;
        2) colorFontName=$red_font ;;
        3) colorFontName=$green_font ;;
        4) colorFontName=$blue_font ;;
        5) colorFontName=$purple_font ;;
        6) colorFontName=$black_font ;;
    esac

    case $3 in
        1) colorBackgroundValue=$white_background ;;
        2) colorBackgroundValue=$red_background ;;
        3) colorBackgroundValue=$green_background ;;
        4) colorBackgroundValue=$blue_background ;;
        5) colorBackgroundValue=$purple_background ;;
        6) colorBackgroundValue=$black_background ;;
    esac

    case $4 in
        1) colorFontValue=$white_font ;;
        2) colorFontValue=$red_font ;;
        3) colorFontValue=$green_font ;;
        4) colorFontValue=$blue_font ;;
        5) colorFontValue=$purple_font ;;
        6) colorFontValue=$black_font ;;
    esac
}

function print_info {
    echo -e "${colorFontName}${colorBackgroundName}HOSTNAME${reset}" "${colorFontValue}${colorBackgroundValue}$HOSTNAME${reset}"
    echo -e "${colorFontName}${colorBackgroundName}TIMEZONE${reset}" "${colorFontValue}${colorBackgroundValue}$TIMEZONE${reset}"
    echo -e "${colorFontName}${colorBackgroundName}USER${reset}" "${colorFontValue}${colorBackgroundValue}$USER${reset}"
    echo -e "${colorFontName}${colorBackgroundName}OS${reset}" "${colorFontValue}${colorBackgroundValue}$OS${reset}"
    echo -e "${colorFontName}${colorBackgroundName}DATE${reset}" "${colorFontValue}${colorBackgroundValue}$DATE${reset}"
    echo -e "${colorFontName}${colorBackgroundName}UPTIME${reset}" "${colorFontValue}${colorBackgroundValue}$UPTIME${reset}"
    echo -e "${colorFontName}${colorBackgroundName}UPTIME_SEC${reset}" "${colorFontValue}${colorBackgroundValue}$UPTIME_SEC${reset}"
    echo -e "${colorFontName}${colorBackgroundName}IP${reset}" "${colorFontValue}${colorBackgroundValue}$IP${reset}"
    echo -e "${colorFontName}${colorBackgroundName}MASK${reset}" "${colorFontValue}${colorBackgroundValue}$MASK${reset}"
    echo -e "${colorFontName}${colorBackgroundName}GATEWAY${reset}" "${colorFontValue}${colorBackgroundValue}$GATEWAY${reset}"
    echo -e "${colorFontName}${colorBackgroundName}RAM_TOTAL${reset}" "${colorFontValue}${colorBackgroundValue}$RAM_TOTAL${reset}"
    echo -e "${colorFontName}${colorBackgroundName}RAM_USED${reset}" "${colorFontValue}${colorBackgroundValue}$RAM_USED${reset}"
    echo -e "${colorFontName}${colorBackgroundName}RAM_FREE${reset}" "${colorFontValue}${colorBackgroundValue}$RAM_FREE${reset}"
    echo -e "${colorFontName}${colorBackgroundName}SPACE_ROOT${reset}" "${colorFontValue}${colorBackgroundValue}$SPACE_ROOT${reset}"
    echo -e "${colorFontName}${colorBackgroundName}SPACE_ROOT_USED${reset}" "${colorFontValue}${colorBackgroundValue}$SPACE_ROOT_USED${reset}"
    echo -e "${colorFontName}${colorBackgroundName}SPACE_ROOT_FREE${reset}" "${colorFontValue}${colorBackgroundValue}$SPACE_ROOT_FREE${reset}"
}