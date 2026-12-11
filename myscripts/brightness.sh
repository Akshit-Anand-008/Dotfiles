#!/usr/bin/env bash

current_brightness=$(brightnessctl get)

if [[ current_brightness -eq 0 ]]; then
	brightnessctl --restore
else
	brightnessctl --save
	brightnessctl set 0
fi
