#!/usr/bin/env bash

CUR_WIFI=$(nmcli -t -f TYPE,NAME con show --active | rg -vw 'lo' | head -n 1 | cut -d: -f2-)
prompt_label="${CUR_WIFI:-Disconnected}"
list=$(nmcli -t -f TYPE,NAME con show | rg '^802-11-wireless:' | cut -d: -f2-)
count=$(echo "$list" | rg -c .)
(( count > 0 )) || exit 0
(( count > 20 )) && count=20
newsel=$(echo "$list" | fuzzel --dmenu --lines="$count" --prompt="[$prompt_label] ") || exit 0

if [[ "$newsel" = "$CUR_WIFI" ]]; then
	notify-send "Already connected to $newsel"
	exit 0;
fi
notify-send "Connecting to $newsel..."

if nmcli connection up "$newsel" &>/dev/null; then
	notify-send "Successfully connected to $newsel"
else
	notify-send "Failed to connect to $newsel"
fi
