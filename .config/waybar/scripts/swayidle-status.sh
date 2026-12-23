#!/bin/sh

if pgrep -x swayidle >/dev/null; then
    printf '{"text":"on","class":"on","tooltip":"swayidle is running"}\n'
else
    printf '{"text":"off","class":"off","tooltip":"swayidle is not running"}\n'
fi
