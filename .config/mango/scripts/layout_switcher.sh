#!/usr/bin/env bash

# layout support: tile,scroller,grid,deck,monocle,center_tile,vertical_tile,vertical_scroller,dwindle
options=(
	"tile"
	"vertical_tile"
	"dwindle"
	"center_tile"
	"scroller"
	"vertical_scroller"
	"monocle"
	"grid"
	"fair"
)
layout=$(printf '%s\n' "${options[@]}" | fuzzel -d --width 20) || exit 0
mmsg dispatch setlayout,$layout

notify-send "$layout" "layout changed to"
