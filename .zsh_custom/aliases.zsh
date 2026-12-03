# ~/.zsh_custom/aliases.zsh — sourced from ~/.zshrc

# --- General ----------------------------------------------------------------
alias ls='eza -lh --group-directories-first --icons=auto'
alias lsa='ls -a'
alias lr='eza -la --sort=modified --reverse'
alias lt='eza --tree --level=2 --long --icons --git'
alias lta='lt -a'
alias ic='cd ~/Library/Mobile\ Documents/com~apple~CloudDocs/'
alias vi='nvim'
alias vim='nvim'
alias zless=$PAGER

# --- Network ----------------------------------------------------------------
alias net-dns-flushcache='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'
alias net-dns-lookup='dscacheutil -q host -a name'
alias net-iperf='iperf3'
alias net-maclookup='maclookup -k "$MACLOOKUP_API_KEY"'   # key now lives in ~/.zsh_secrets
alias net-ipinfo='ipinfo myip'
alias net-check-port-tcp='nc -zv'
alias net-check-port-udp='nc -zvu'
alias net-route-get='route get'
alias net-tcp-ping='tcping'
alias net-tls-scan='cryptonice'
alias net-tls-show-certs='openssl s_client -showcerts -connect'

# --- SSH / serial -----------------------------------------------------------
alias ssh-no-key='ssh -o PubkeyAuthentication=no'
alias ssh-legacy='container run -it --rm ubuntu:14.04 bash -c "apt update && apt install -y openssh-client && bash"'
alias cu='sudo cu --nostop -l /dev/cu.usbserial-110'

# --- Apps -------------------------------------------------------------------
alias ghostty='/Applications/Ghostty.app/Contents/MacOS/ghostty'
alias ghostty-edit-config='ghostty +edit-config'
alias ghostty-list-keybinds='ghostty +list-keybinds --default'
alias ghostty-show-config='ghostty +show-config'
alias ghostty-show-config-default='ghostty +show-config --default --docs'
alias hammerspoon-edit-config='vi ~/.config/Hammerspoon2/init.js'
alias op-signin='eval $(op signin paladin)'
alias python='/opt/homebrew/bin/python3'
alias pip='/opt/homebrew/bin/pip3'
alias servo-fix-permissions='xattr -r -d com.apple.quarantine /Applications/Servo.app'
alias tailscale='/Applications/Tailscale.app/Contents/MacOS/Tailscale'

# --- Security ---------------------------------------------------------------
alias sec-pdf-signature='pdfsig'

# --- Dotfiles / shell config ------------------------------------------------
alias config='git --git-dir=$HOME/.cfg/ --work-tree=$HOME'
alias zsh-edit-aliases='vi ~/.zsh_custom/aliases.zsh'
alias zsh-edit-colors='vi ~/.zsh_custom/colors.zsh'
alias zsh-edit-zprofile='vi ~/.zprofile'
alias zsh-edit-zshrc='vi ~/.zshrc'
alias zsh-reload='exec zsh -l'

