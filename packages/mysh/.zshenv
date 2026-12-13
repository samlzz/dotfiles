### ─────────────────────────────────────────────────────────────
### XDG Environment Variables
### ─────────────────────────────────────────────────────────────

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

export XDG_PICTURES_DIR="$HOME/Pictures"
export XDG_VIDEO_DIR="$HOME/Videos"

### ─────────────────────────────────────────────────────────────
### Force XDG usage
### ─────────────────────────────────────────────────────────────

export GNUPGHOME="$XDG_DATA_HOME/gnupg"
export CARGO_HOME="$XDG_DATA_HOME/cargo"
export RUSTUP_HOME="$XDG_DATA_HOME/rustup"
export PNPM_HOME="$XDG_DATA_HOME/pnpm"
export GOPATH="$XDG_DATA_HOME/go"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"
export DOCKER_CONFIG="$XDG_CONFIG_HOME/docker"

### ─────────────────────────────────────────────────────────────
### Pager config
### ─────────────────────────────────────────────────────────────

export COLORTERM=truecolor

export LESS='--mouse --wheel-lines=3 -RF'
export PAGER='less'

# Use bat as manpager with stripped ANSI
if command -v bat &> /dev/null; then
  export MANPAGER="sh -c 'sed -u -e \"s/\\x1B\[[0-9;]*m//g; s/.\\x08//g\" | bat -p -lman'"
else
  export MANPAGER='less -R'
fi

### ─────────────────────────────────────────────────────────────
### Editor config
### ─────────────────────────────────────────────────────────────

if command -v nvim &> /dev/null; then
  export EDITOR=nvim
elif command -v vim &> /dev/null; then
  export EDITOR=vim
else
  export EDITOR=nano
fi

### ─────────────────────────────────────────────────────────────
### Zsh config
### ─────────────────────────────────────────────────────────────

export ZSH="$XDG_DATA_HOME/oh-my-zsh"

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

export ZSH_COMPDUMP="$XDG_CACHE_HOME/zsh/zcompdump-$HOST-$ZSH_VERSION"

### ─────────────────────────────────────────────────────────────
### Ssh agent config
### ─────────────────────────────────────────────────────────────
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
