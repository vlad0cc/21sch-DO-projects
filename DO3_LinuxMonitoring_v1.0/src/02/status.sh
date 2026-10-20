#!/bin/bash

read -p "Do you want to save it in file? Y/N: " answer

if [[ "$answer" == "Y" || "$answer" == "y" ]]; then

    ./info.sh > `date +%d_%m_%y_%H_%M_%S`.status

    echo -en '\n'
    echo "File is in the current directory"
fi

