#!/usr/bin/env bash

TIMEOUT=300
HIDE_TIME=10
idle_since=0

# Detect idle/resume events
trap 'idle_since=$(date +%s)' USR1
trap 'idle_since=0' USR2

# Start swayidle
swayidle -w \
    timeout 1 "kill -USR1 $$" \
    resume "kill -USR2 $$" &

SWAYIDLE_PID=$!

cleanup() {
    kill "$SWAYIDLE_PID" 2>/dev/null
}
trap cleanup EXIT

while true; do
    now=$(date +%s)

    if (( idle_since == 0 )); then
        printf '{"text":"paused","class":"paused"}\n'
    else
        elapsed=$((now - idle_since))
        remaining=$((TIMEOUT - elapsed))

        (( remaining < 0 )) && remaining=0

        if (( elapsed < HIDE_TIME )); then
            printf '{"text":"paused","class":"paused"}\n'
        else
            minutes=$((remaining / 60))
            seconds=$((remaining % 60))

            printf '{"text":"%02d:%02d","tooltip":"Idle countdown","class":"countdown"}\n' \
                "$minutes" "$seconds"
        fi
    fi

    sleep 1
done
