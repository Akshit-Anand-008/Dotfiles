#!/usr/bin/env bash

export CUR_WIFI=$(nmcli -t -f TYPE,NAME con show --active | rg -vw 'lo' | head -n 1 | cut -d: -f2-)
prompt_label="${CUR_WIFI:-Disconnected}"
wifi="WIFI [$prompt_label]"

myopen(){
	local file="$1"
	local mime
	mime=$(file -biL "$file")
	case "$mime" in
		*text*|*empty*|application/json|application/xml)
			alacritty -e "${VISUAL:-nvim}" "$file" ;;
		*)
			xdg-open "$file" &>/dev/null & ;;
	esac
}

options=(
	"$wifi"
	Bluetooth
	Calculator
	Files
)

selection=$(printf '%s\n' "${options[@]}" | fuzzel --dmenu) || exit 0

case "$selection" in
	"Calculator")
		alacritty --class="Calculator" -e fend;;

	"Files")
		ans=$(fd -t f -C "$HOME" | fuzzel -d) || exit 0;
		myopen "$ans";;
		# alacritty --title="nnn" -e nnn -p "$NNN_PICK" "$HOME"
		# ans=$(cat "$NNN_PICK")
		# myopen "$ans";;

	"$wifi")
		nmcli radio wifi on
		"$HOME/launcherscripts/wifi.sh";;

	Bluetooth)
		alacritty --class="FTerm" -e bluetui;;

	*)
		result=$(echo "scale=2;$selection" | bc -l)
		echo -n "$result" | wl-copy
		notify-send "$result"
		exit 0 ;;
esac
