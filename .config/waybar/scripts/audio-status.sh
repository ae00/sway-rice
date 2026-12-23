#!/bin/bash

if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED; then
    echo '{"text": "off", "class": "muted", "tooltip": "Audio muted"}'
else
    echo '{"text": "on", "class": "unmuted", "tooltip": "Audio on"}'
fi
