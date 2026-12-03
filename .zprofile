# ~/.zprofile — login shells (Ghostty and tmux both start login shells on macOS)
# Environment and PATH live here; interactive-only settings live in ~/.zshrc.

# --- PATH -------------------------------------------------------------------
# macOS already runs path_helper from /etc/zprofile, so no need to reset PATH
# or source /etc/profile. `typeset -U` keeps entries unique, which matters
# because tmux panes re-run this file.
typeset -U path manpath
path=(
  /opt/homebrew/opt/libressl/bin
  /opt/opensmtpd/bin
  /opt/openssh/bin
  /opt/tmux/bin
  $HOME/bin
  $HOME/.local/bin
  $HOME/.cargo/bin
  $HOME/go/bin
  $HOME/.modular/bin
  $HOME/.amp/bin
  $path
)

# Homebrew goes last so it is prepended (same effective order as before:
# Homebrew wins over /opt/*). It also sets MANPATH, INFOPATH and FPATH.
eval "$(/opt/homebrew/bin/brew shellenv)"

export MANPATH="/opt/tmux/man:/opt/openssh/share/man:/opt/opensmtpd/share/man:$MANPATH"

export EDITOR=nvim
export VISUAL=nvim
export MODULAR_HOME="$HOME/.modular"
export SSH_AUTH_SOCK=$HOME/.ssh/agent.sock

# Secrets (API keys etc.) live in an untracked file, never in this repo
[[ -f $HOME/.zsh_secrets ]] && source "$HOME/.zsh_secrets"
