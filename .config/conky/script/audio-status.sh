#!/bin/sh

if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED; then
    printf 'Muted\n'
else
    printf 'Active\n'
fi
