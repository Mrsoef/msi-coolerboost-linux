#!/bin/bash

STATE_FILE="/tmp/coolerboost_state"

if [ -f "$STATE_FILE" ]; then
    sudo /home/mrsoef/isw/isw -b off
    rm "$STATE_FILE"
    notify-send "CoolerBoost" "CoolerBoost UIT"
else
    sudo /home/mrsoef/isw/isw -b on
    touch "$STATE_FILE"
    notify-send "CoolerBoost" "CoolerBoost AAN"
fi
