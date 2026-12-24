#!/bin/sh

if pgrep -x swayidle >/dev/null; then
    printf 'on\n'
else
    printf 'off\n'
fi
