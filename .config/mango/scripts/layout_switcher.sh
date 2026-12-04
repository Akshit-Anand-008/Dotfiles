#!/usr/bin/env bash

# layout support: tile,scroller,grid,deck,monocle,center_tile,vertical_tile,vertical_scroller,dwindle
available_layouts=(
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
layout=$(printf '%s\n' "${available_layouts[@]}" | fuzzel -d)
mmsg dispatch setlayout,$layout

notify-send "$layout" "layout changed to"
