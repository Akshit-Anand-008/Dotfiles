#!/usr/bin/env bash

export CUR_WIFI=$(nmcli -t -f TYPE,NAME con show --active | rg -vw 'lo' | head -n 1 | cut -d: -f2-)
prompt_label="${CUR_WIFI:-Disconnected}"
wifi="WIFI [$prompt_label]"

options=(
	"$wifi"
	Bluetooth
	Calculator
	Files
	Dictionary
)

selection=$(printf '%s\n' "${options[@]}" | fuzzel --dmenu) || exit 0

case "$selection" in
	"Calculator")
		alacritty --class="Calculator" -e fend;;

	"Files")
		ans=$(fd -t f -C "$HOME" | fuzzel -d) || exit 0;
		myopen "$ans";;
		# alacritty --class=fterm -e nnn -p "$NNN_PICK" "$HOME"
		# ans=$(cat "$NNN_PICK")
		# myopen "$ans";;

	"$wifi")
		nmcli radio wifi on
		"$HOME/launcherscripts/wifi.sh";;

	Bluetooth)
		alacritty --class="fterm" -e bluetui;;

	Dictionary)
		export SDCV_PAGER="bat --style=plain --language=YAML"
		alacritty -e sdcv;;

	*)
		result=$(fend --eval "$selection")
		wl-copy "$result"
		notify-send "$result"
		exit 0 ;;
esac
