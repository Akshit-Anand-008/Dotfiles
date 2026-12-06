#!/usr/bin/env bash

file="$1"
mime=$(file -biL "$file")
case "$mime" in
	*text*|*empty*|application/json|application/xml)
		alacritty -e "${VISUAL:-nvim}" "$file" ;;
	*)
		xdg-open "$file" &>/dev/null & ;;
esac
