#!/usr/bin/env bash

# Define the options with Nerd Font icons
lock=" Lock"
logout=" Logout"
suspend=" Suspend"
reboot=" Reboot"
shutdown=" Shutdown"

# Pass the options to Rofi. It will use your existing config.rasi theme!
options="$lock\n$logout\n$suspend\n$reboot\n$shutdown"
chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power" -lines 5 -width 15)

# Execute the chosen command
case $chosen in
    $lock)
        i3lock-fancy ;;
    $logout)
        i3-msg exit ;;
    $suspend)
        systemctl suspend ;;
    $reboot)
        systemctl reboot ;;
    $shutdown)
        systemctl poweroff ;;
esac
