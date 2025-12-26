#######################################
# Environment
#######################################
export EDITOR="nvim"
export SUDO_EDITOR="nvim"

# Let the terminal/tmux set $TERM; avoid forcing it here.

#######################################
# History (robust + sane)
#######################################
HISTFILE="$HOME/.history"
HISTSIZE=10000
SAVEHIST=50000

setopt inc_append_history
setopt share_history
setopt hist_ignore_dups
setopt hist_ignore_space
setopt hist_reduce_blanks
setopt extended_history
setopt autocd

#######################################
# PATH (single source of truth)
#######################################
export PATH="/opt/homebrew/bin:/opt/homebrew/opt/curl/bin:$HOME/.local/bin:$PATH"

#######################################
# Completions (incl. Docker)
#######################################
fpath=("$HOME/.docker/completions" $fpath)
autoload -Uz compinit
compinit -C -d "$HOME/.zcompdump"

#######################################
# Prompt (Starship)
#######################################
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
command -v starship >/dev/null && eval "$(starship init zsh)"

#######################################
# zsh plugins (order matters)
#######################################
# autosuggestions first
[[ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
# syntax highlighting last
[[ -r /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

#######################################
# Tooling
#######################################
# fzf keybindings & completion
command -v fzf >/dev/null && eval "$(fzf --zsh)"

# smarter cd
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# runtime manager (Node / Python / etc)
command -v mise >/dev/null && eval "$(mise activate zsh)"

#######################################
# Aliases
#######################################
alias ls="eza --icons"
alias cat="bat"
alias v="nvim"
alias cls="clear"
alias ..="cd .."
alias ...="cd ../.."

# zoxide-powered cd with fallback
cd () {
  if (( $# == 0 )); then
    builtin cd ~
    return
  fi

  if command -v z >/dev/null; then
    z "$@" 2>/dev/null && return
  fi

  builtin cd "$@"
}

#######################################
# tmux launcher (project-first workflow)
#######################################
tm() {
  local dir name

  command -v zoxide >/dev/null || return
  command -v fzf >/dev/null || return
  command -v tmux >/dev/null || return

  dir=$(zoxide query --list | fzf --prompt="tmux project > ") || return
  name=$(basename "$dir")

  tmux new-session -A -s "$name" -c "$dir"
}
