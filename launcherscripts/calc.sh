#!/usr/bin/env bash

par="$*"
if [ -z "$str" ] || [[ "$str" =~ ^[[:space:]]*$ ]]; then
	alacritty -e fend;
else
	result=$(fend --eval "$par")
	wl-copy "$result"
	notify-send "$result";
fi
