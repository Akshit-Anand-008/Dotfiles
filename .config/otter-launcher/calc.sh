#!/usr/bin/env bash

par="$*"
if [[ -z "${par// /}" ]]; then
	alacritty -e fend;
else
	result=$(fend --eval "$par")
	wl-copy "$result"
	notify-send "$result";
fi
