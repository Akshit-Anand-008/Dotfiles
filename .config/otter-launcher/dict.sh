#!/usr/bin/env bash

par="$*"
if [[ -z "${par// /}" ]]; then
	$TERMINAL --class="bigterm" -e sdcv;
else
	echo "$par"
	$TERMINAL --class="bigterm" -e sh -c "sdcv -n $par | less"
fi
