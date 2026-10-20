#!/bin/bash

HOSTNAME=$HOSTNAME
TIMEZONE="$(cat /etc/timezone) UTC$(date +"%:::z")"
USER=$USER
OS="$(cat /etc/issue | awk '{print $1" "$2}')"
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

echo HOSTNAME = $HOSTNAME
echo TIMEZONE = $TIMEZONE
echo USER = $USER
echo OS = $OS
echo DATE = $DATE
echo UPTIME = $UPTIME
echo UPTIME_SEC = $UPTIME_SEC
echo IP = $IP
echo MASK = $MASK
echo GATEWAY = $GATEWAY
echo RAM_TOTAL = $RAM_TOTAL
echo RAM_USED = $RAM_USED
echo RAM_FREE = $RAM_FREE
echo SPACE_ROOT = $SPACE_ROOT
echo SPACE_ROOT_USED = $SPACE_ROOT_USED
echo SPACE_ROOT_FREE = $SPACE_ROOT_FREE
