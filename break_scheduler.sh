#!/usr/bin/env bash
set -e

CONFIG_FILE="$(dirname "$0")/config.txt"
source "$CONFIG_FILE"
WORK=$WORK_SEC
BREAK=$BREAK_SEC

break_popup() {
    BREAK_TIME=$1
    REMAINING=$BREAK_TIME
    while [ $REMAINING -gt 0 ]; do
        START=$(date +%s)
        GTK_THEME=Adwaita:dark yad \
            --fullscreen \
            --on-top \
            --undecorated \
            --no-buttons \
            --center \
            --text-align=center \
            --timeout="$BREAK_TIME" \
            --timeout-indicator=top \
            --text="<span font='42' foreground='#cccccc'>Take a break\n\nStretch / walk</span>" \
            || true
        END_POPUP=$(date +%s)
        ELAPSED=$(( END_POPUP - START ))
        REMAINING=$(( REMAINING - ELAPSED ))
    done
}

while true
do
    sleep "$WORK"

    playerctl pause 2>/dev/null || true

    break_popup "$BREAK"
done