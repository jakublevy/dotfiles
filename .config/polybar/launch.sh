#!/bin/sh
# Start one polybar per monitor; the bar on the primary monitor gets the tray.
# Stays in the foreground until the bars exit, so polybar.service tracks them.

polybar --list-monitors | {
    while IFS= read -r line; do
        case $line in
            *'(primary)'*) bar=primary ;;
            *) bar=secondary ;;
        esac
        MONITOR=${line%%:*} polybar --reload "$bar" &
    done
    wait
}
