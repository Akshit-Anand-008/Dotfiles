#!/usr/bin/env bash

if pgrep -x "otter-launcher" >/dev/null; then
	pkill -x "otter-launcher"
else
	alacritty --class="fterm" -e otter-launcher &
fi
