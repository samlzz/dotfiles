### ─────────────────────────────────────────────────────────────
### Buffer line editor
### ─────────────────────────────────────────────────────────────
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^g' edit-command-line

### ─────────────────────────────────────────────────────────────
### Undo / Redo
### ─────────────────────────────────────────────────────────────

bindkey '^Xu' undo

bindkey '^Xr' redo

### ─────────────────────────────────────────────────────────────
### Copy current command
### ─────────────────────────────────────────────────────────────
copy-command() {
	echo -n "$BUFFER" | wl-copy
	zle -M "Copied to clipboard"
}
zle -N copy-command
bindkey '^Xc' copy-command

### ─────────────────────────────────────────────────────────────
### Cut / paste the current command
### ─────────────────────────────────────────────────────────────
cut-command() {
	zle copy-command
	BUFFER=""
	zle -M "Cut to clipboard"
}
zle -N cut-command
bindkey '^Xx' cut-command

paste-command() {
	LBUFFER+="$(wl-paste -n)"
}
zle -N paste-command
bindkey '^Xp' paste-command

### ─────────────────────────────────────────────────────────────
### Kill / help rebinds (Ctrl-x family)
### ─────────────────────────────────────────────────────────────
# One key per action: the old Ctrl-k, Alt-d and Alt-h are unbound.
# Ctrl-x d is left unbound on purpose (prefix of Ctrl-x d d), so no
# KEYTIMEOUT delay applies. Ctrl-u is kept.
bindkey -r '^K' '^[d' '^[h' '^[H'
bindkey '^XD' kill-line
bindkey '^Xdd' kill-whole-line
bindkey '^Xw' kill-word
bindkey '^Xh' run-help

### ─────────────────────────────────────────────────────────────
### Shortcut cheatsheet (Ctrl-x ?): fzf popup built from shortcuts.md
### ─────────────────────────────────────────────────────────────
show-shortcuts() {
	local file="${ZDOTDIR:-$HOME/.config/zsh}/shortcuts.md"
	if [[ ! -r $file ]]; then
		zle -M "shortcuts.md not found: $file"
		return
	fi
	local -a opts=(
		--ansi --layout=reverse --no-sort --border=rounded
		--border-label=' shortcuts ' --prompt='> '
		--bind 'enter:abort'
	)
	if [[ -n $TMUX ]]; then
		opts+=(--tmux 'center,80%,60%')
	else
		opts+=(--height=60%)
	fi
	# Category (mauve), key (peach), action (text): Catppuccin Mocha.
	awk '
		BEGIN { FS = "|" }
		/^## / { cat = substr($0, 4); next }
		/^\|/ && cat != "" {
			key = $2; act = $3
			gsub(/^[ \t]+|[ \t]+$/, "", key)
			gsub(/^[ \t]+|[ \t]+$/, "", act)
			if (key == "Key" || key ~ /^-+$/) next
			gsub(/`/, "", key)
			printf "\033[38;2;203;166;247m%-16s\033[0m \033[38;2;250;179;135m%-38s\033[0m \033[38;2;205;214;244m%s\033[0m\n", cat, key, act
		}
	' "$file" | fzf "${opts[@]}"
	zle reset-prompt
}
zle -N show-shortcuts
bindkey '^X?' show-shortcuts
