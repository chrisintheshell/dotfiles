# ~/.zshrc — interactive shells only

# --- History ----------------------------------------------------------------
HISTSIZE=100000
SAVEHIST=100000
setopt EXTENDED_HISTORY        # record timestamps
setopt SHARE_HISTORY           # share across sessions (tmux panes)
setopt HIST_IGNORE_ALL_DUPS    # drop older duplicate entries
setopt HIST_IGNORE_SPACE       # leading space = don't record
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY             # show !! expansions before running

# --- Shell options ----------------------------------------------------------
setopt NO_BEEP

# --- Key bindings -----------------------------------------------------------
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search     # Up: search history by prefix
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
bindkey '^[[H' beginning-of-line               # Home
bindkey '^[[F' end-of-line                     # End
bindkey '^[[3~' delete-char                    # Delete
bindkey '^[[1;5C' forward-word                 # Ctrl-Right
bindkey '^[[1;5D' backward-word                # Ctrl-Left
bindkey '^[[1;3C' forward-word                 # Option-Right
bindkey '^[[1;3D' backward-word                # Option-Left

# --- Colors, aliases --------------------------------------------------------
[[ -f $HOME/.zsh_custom/colors.zsh ]]  && source "$HOME/.zsh_custom/colors.zsh"
[[ -f $HOME/.zsh_custom/aliases.zsh ]] && source "$HOME/.zsh_custom/aliases.zsh"

# --- Prompt (keep last) -----------------------------------------------------
eval "$(starship init zsh)"
