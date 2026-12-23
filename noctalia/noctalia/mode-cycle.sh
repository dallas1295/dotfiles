#!/usr/bin/env bash

## GET THEME FIRST ##
curr_theme=$(noctalia msg theme-mode-get)
if [[ $curr_theme == "light" ]]; then
    noctalia msg theme-mode-set dark
    notify-send "Setting Dark Mode"
elif [[ $curr_theme == "dark" ]]; then
    noctalia msg theme-mode-set auto
    notify-send "Setting Auto Light/Dark Mode"
fi
