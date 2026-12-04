mkcd() {
	mkdir -p "$1" && cd "$1"
}

jot() {
	local target
	target="$NB_DIR/jotted.md"
	mkdir -p "$(dirname "$target")"
	echo "- [$(date "+%Y-%m-%d %H:%M")]: $*" >> "$target"
}

fw() {
	local file
	file=$(fd --type file --search-path "$WIKI_PATH" | fzf) || return
	[[ -f "$file" ]] && nvim "$file"
}

fh() {
	local file
	file=$(fd --type file --search-path "$HOME" | fzf) || return
	[[ -f "$file" ]] && "$NNN_OPENER" "$file"
}

f() {
	local file
	file=$(fd --type file | fzf) || return
	[[ -f "$file" ]] && "$NNN_OPENER"  "$file"
}

d() {
	local dir
	dir=$(fd --type directory --base-directory "$HOME" | fzf) || return
	dir="$HOME/$dir"
	[[ -d "$dir" ]] && cd "$dir"
}

function n() {
	if [ -n "$NNNLVL" ] && [ "${NNNLVL:-0}" -ge 1 ]; then
		echo "nnn is already running"
		return
	fi
	export NNN_TMPFILE="${XDG_CONFIG_HOME:-$HOME/.config/nnn}/.lastd"
	mkdir -p "$(dirname "$NNN_TMPFILE")"
	command nnn "$@"
	if [ -f "$NNN_TMPFILE" ]; then
		. "$NNN_TMPFILE"
		rm -f "$NNN_TMPFILE" > /dev/null
	fi
}

function osc7-pwd() {
    emulate -L zsh # also sets localoptions for us
    setopt extendedglob
    local LC_ALL=C
    printf '\e]7;file://%s%s\e\' $HOST ${PWD//(#m)([^@-Za-z&-;_~])/%${(l:2::0:)$(([##16]#MATCH))}}
}

function chpwd-osc7-pwd() {
    (( ZSH_SUBSHELL )) || osc7-pwd
}
add-zsh-hook -Uz chpwd chpwd-osc7-pwd
