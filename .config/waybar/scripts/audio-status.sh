#!/bin/bash

if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED; then
	echo '{"text": "off", "class": "muted", "tooltip": "Audio muted (use win+m to toggle)"}'
else
	echo '{"text": "on", "class": "unmuted", "tooltip": "Audio on (use win+m to toggle)"}'
fi
