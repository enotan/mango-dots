#!/bin/sh

waybar >/dev/null 2>&1 &
pgrep -x mako >/dev/null 2>&1 || mako >/dev/null 2>&1 &
gentoo-pipewire-launcher >/dev/null 2>&1 &
pgrep -x swayidle >/dev/null 2>&1 || swayidle -w \
    timeout 600 session-lock \
    before-sleep session-lock >/dev/null 2>&1 &
