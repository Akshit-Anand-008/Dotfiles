#!/usr/bin/env bash

par="$*"
if [[ -z "${par// /}" ]]; then
	alacritty --class="Dictionary" -e sdcv;
else
	echo "$par"
	alacritty --class="Dictionary" -e sh -c "sdcv -n $par | less"
fi
