#!/usr/bin/env bash

available_layouts=(
	"tile"
	"dwindle"
	"center_tile"
	"scroller"
	"vertical_scroller"
	"monocle"
	"grid"
	"fair"
	)
layout=$(printf '%s\n' "${available_layouts[@]}" | fuzzel -d)
mmsg dispatch setlayout,$layout
