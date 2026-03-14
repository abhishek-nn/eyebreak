#!/usr/bin/env bash

set -e
echo "[DEBUG] Script started"

CONFIG_FILE="$(dirname "$0")/config.txt"
echo "[DEBUG] CONFIG_FILE: $CONFIG_FILE"

# Load configuration
source "$CONFIG_FILE"
echo "[DEBUG] Configuration loaded: WORK_SEC=$WORK_SEC, BREAK_SEC=$BREAK_SEC"

WORK=$WORK_SEC
BREAK=$BREAK_SEC
echo "[DEBUG] WORK: $WORK, BREAK: $BREAK"

break_popup() {
    BREAK_TIME=$1
    echo "[DEBUG] break_popup called with BREAK_TIME: $BREAK_TIME"
    REMAINING=$BREAK_TIME
    while [ $REMAINING -gt 0 ]; do
        echo "[DEBUG] Showing zenity popup for $REMAINING seconds"
        START=$(date +%s)
        # zenity --warning \
        #     --text="Take a break\nStretch / walk\nRemaining: $REMAINING seconds" \
        #     --width=800 \
        #     --height=600 \
        #     --timeout="$REMAINING" \
        #     || true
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
        echo "[DEBUG] zenity popup closed, ELAPSED: $ELAPSED, REMAINING: $REMAINING"
    done
    echo "[DEBUG] break_popup finished"
}

while true
do
    echo "[DEBUG] Main loop: sleeping for $WORK seconds"
    sleep "$WORK"

    # Pause media players
    echo "[DEBUG] Pausing media players"
    playerctl pause 2>/dev/null || true

    echo "[DEBUG] Calling break_popup with $BREAK seconds"
    break_popup "$BREAK"

    echo "[DEBUG] Main loop iteration complete"
done