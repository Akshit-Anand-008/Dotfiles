#!/usr/bin/env bash

OUT_DIR="$HOME/Videos/Recordings"

if pgrep -x "wf-recorder" > /dev/null; then
	if pkill -SIGINT -x "wf-recorder"; then
		notify-send "Recording Saved" "Saved to $OUT_DIR"
	else
		notify-send "Recording Error"
	fi
	exit 0;
fi

options=(
	"fullscreen"
	"slurp"
	"Audio-fullscreen"
	"Audio-slurp"
)
selection=$(printf '%s\n' "${options[@]}" | fuzzel --width 17 --lines 4 --dmenu) || exit 0
FILE="$OUT_DIR/$(date +%Y-%m-%d_%H-%M-%S).mp4"
args=()
[[ $selection == Audio-* ]] && args=(--audio)

case "${selection:-fullscreen}" in

	*fullscreen)
		notify-send "Recording started"
		wf-recorder "${args[@]}" -f "$FILE"
	;;

	*slurp)
		notify-send "Select region to start recording"
		geom=$(slurp) || exit 0
		[ -n "$geom" ] || exit 0
		notify-send "Recording started"
		wf-recorder "${args[@]}" -g "$geom" -f "$FILE"
	;;

	*)
		notify-send "Recording Error" "Unknown option: $selection"
		exit 1
	;;
esac
