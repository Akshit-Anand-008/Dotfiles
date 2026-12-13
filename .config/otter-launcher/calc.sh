#!/usr/bin/env bash

par="$*"
if [[ -z "${par// /}" ]]; then
	$TERMINAL --app-id="fterm" -e fend;
else
	result=$(fend --eval "$par")
	wl-copy "$result"
	notify-send "$result";
fi
