#!/usr/bin/env bash

CUR_WIFI=$(nmcli -t -f TYPE,NAME con show --active | rg -vw 'lo' | head -n 1 | cut -d: -f2-)
prompt_label="${CUR_WIFI:-Disconnected}"
wifi="WiFi [$prompt_label]"

options=(
	"$wifi"
	Bluetooth
	Calculator
	Files
	Dictionary
)

selection=$(printf '%s\n' "${options[@]}" | fuzzel --lines 5 --dmenu) || exit 0

case "$selection" in
	"Calculator")
		$TERMINAL --class="Calculator" -e fend;;

	"Files")
		ans=$(fd -t f -C "$HOME" | fuzzel --width=55 --dmenu) || exit 0;
		myopen "$ans";;
		# $TERMINAL --class=fterm -e nnn -p "$NNN_PICK" "$HOME"
		# ans=$(cat "$NNN_PICK")
		# myopen "$ans";;

	"$wifi")
		nmcli radio wifi on
		"$HOME/launcherscripts/wifi.sh";;

	Bluetooth)
		$TERMINAL --class="bigterm" -e bluetui;;

	Dictionary)
		# export SDCV_PAGER="bat --style=plain"
		export SDCV_PAGER="less"
		$TERMINAL --class="Dictionary" -e sdcv;;

	*)
		result=$(fend --eval "$selection")
		wl-copy "$result"
		notify-send "$result"
		exit 0 ;;
esac
