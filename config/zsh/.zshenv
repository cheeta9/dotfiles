### locale ###
export LANG="en_US.UTF-8"

### XDG ###
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"
export XDG_CACHE_HOME="$HOME/.cache"

### Deno ###
export DENO_INSTALL="$XDG_DATA_HOME/deno"

### nb ###
export NB_DIR="$HOME/src/github.com/cheeta9/nb"

### editor ###
export EDITOR="nvim"
export VISUAL="nvim"

### zsh ###
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
# Rust（rustup が追加。入っていないマシンでもエラーにしない）
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
