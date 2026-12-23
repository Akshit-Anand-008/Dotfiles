#!/usr/bin/env bash

par="$*"
if [[ -z "${par// /}" ]]; then
	fd -t f -C "$HOME" | fzf | setsid -f xargs -r -I {} myopen '{}'
else
	file=$(fd -t f --search-path "$HOME" | fzf --filter="$par" | head -n 1)
	if [[ -n "$file" ]]; then
		setsid -f myopen "$file" </dev/null >/dev/null 2>&1
	fi
fi
