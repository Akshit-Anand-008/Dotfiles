#!/usr/bin/env bash

if pgrep -x "otter-launcher" >/dev/null; then
	pkill -x "otter-launcher"
else
	foot --app-id="fterm" otter-launcher &
fi
