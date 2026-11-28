[[ ! "$XDG_DATA_HOME/zsh" ]] && mkdir "$XDG_DATA_HOME/zsh"
[[ ! "$XDG_STATE_HOME/zsh" ]] && mkdir "$XDG_STATE_HOME/zsh"
[[ ! "$XDG_CACHE_HOME/zsh" ]] && mkdir "$XDG_CACHE_HOME/zsh"

### ─────────────────────────────────────────────────────────────
### Plugins
### ─────────────────────────────────────────────────────────────
plugins=(
  you-should-use
  fast-syntax-highlighting
  zsh-autosuggestions
  fzf-tab
)

### ─────────────────────────────────────────────────────────────
### Oh-My-Zsh / Completion Setting
### ─────────────────────────────────────────────────────────────
# Everything OMZ reads must be set before sourcing it
COMPLETION_WAITING_DOTS="true"
zstyle ':omz:update' mode auto

# Added before OMZ's compinit so the dump stays valid between shells
SITE_FUNCTIONS="$XDG_DATA_HOME/zsh/site-functions"
fpath+=("$SITE_FUNCTIONS")

source "$ZSH/oh-my-zsh.sh"

zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

### ─────────────────────────────────────────────────────────────
### Zsh History
### ─────────────────────────────────────────────────────────────
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000

setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

setopt INC_APPEND_HISTORY_TIME
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY

### ─────────────────────────────────────────────────────────────
### Oh-My-Posh Configuration
### ─────────────────────────────────────────────────────────────
eval "$($HOME/.local/bin/oh-my-posh init zsh --config $XDG_CONFIG_HOME/ohmyposh/mocha_zen.toml)"

### ─────────────────────────────────────────────────────────────
### CLI Tools Initialization
### ─────────────────────────────────────────────────────────────

# Zoxide (cd alternative)
if command -v zoxide &> /dev/null; then
  eval "$(zoxide init zsh --cmd cd)"
fi

# Use trashcli to rm files 10 minutes later
if command -v trash-put &> /dev/null; then
  del() {
    trash-put "$@" && \
	    systemd-run --user --on-active=10min trash-empty 0.007 &> /dev/null
  }

  restore() {
    mv "$XDG_DATA_HOME/Trash/files/$1" .
  }
fi

### ─────────────────────────────────────────────────────────────
### Completion
### ─────────────────────────────────────────────────────────────
# compinit already run by OMZ
[[ -f "$SITE_FUNCTIONS/custom_completion.zsh" ]] && source "$SITE_FUNCTIONS/custom_completion.zsh"

# Overwrite _devtodo binding to my todo script
compdef _todo todo

# For rm_secure
zmodload zsh/complist

### ─────────────────────────────────────────────────────────────
### Load sub config
### ─────────────────────────────────────────────────────────────
for f in "$ZDOTDIR"/conf.d/*; do
    source "$f"
done

### ─────────────────────────────────────────────────────────────
### nvm configuration
### ─────────────────────────────────────────────────────────────
# Lazy-load: put the default node on PATH, source nvm.sh on first `nvm` call
export NVM_DIR="$XDG_CONFIG_HOME/nvm"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  () {
    local default bins
    [[ -r "$NVM_DIR/alias/default" ]] && default="$(<"$NVM_DIR/alias/default")"
    default="${default#v}"
    bins=("$NVM_DIR"/versions/node/v${default}*(N/nOn[1]))
    (( ${#bins} )) || bins=("$NVM_DIR"/versions/node/v*(N/nOn[1]))
    (( ${#bins} )) && path=("$bins[1]/bin" $path)
  }

  nvm() {
    unfunction nvm
    source "$NVM_DIR/nvm.sh"
    nvm "$@"
  }
fi

### ─────────────────────────────────────────────────────────────
### PATH 
### ─────────────────────────────────────────────────────────────
#?# 'path' is a special zsh variable, a table of string synched 
#?# on '$PATH'
typeset -U path PATH

path+=(
  "$HOME/.local/bin"
  "$HOME/.local/share/pnpm"
  "$CARGO_HOME/bin"
  "$HOME/.dotnet/tools"
)

export PATH

