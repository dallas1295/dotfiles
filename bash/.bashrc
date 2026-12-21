PS1='\[\e[1;32m\]\u\[\e[0m\]@ \[\e[36m\]\w\[\e[0m\] \$ '

eval "$(fzf --bash)"
eval "$(zoxide init bash)"

# If you are inside vterm, map 'e' or 'emacs' to open files in the host instance
if [ "$INSIDE_EMACS" = "vterm" ]; then
    e() {
        vterm_cmd find-file "$(realpath "${1:-.}")"
    }
fi

# if [ -z "$TMUX" ] && [ -t 1 ]; then
#   tmux attach -t main 2>/dev/null || tmux new -s main
# fi

PATH="$PATH:$HOME/thirdparty/bin"
PATH="$PATH:$HOME/opt/bin"
PATH="$PATH:$HOME/.cargo/bin"
PATH="$PATH:$HOME/go/bin"
PATH="$PATH:$HOME/.opencode/bin"
export EDITOR="nvim"

alias gg='gitu'
alias svim='sudo -E nvim'
alias spark='~/dotfiles/scripts/spark'
alias llm='sudo systemctl restart llama'

alias pacman='yay'

# alias poweroff='loginctl poweroff'
# alias reboot='loginctl reboot'
# alias xi='sudo xbps-install'
# alias xr='sudo xbps-remove'
# alias xq='sudo xbps-query -Rs'
# alias xu='sudo xbps-install -Su'
# alias vsv='sudo vsv'

alias mu='~/thirdparty/data/mullvad/mullvad_up.sh'
alias md='~/thirdparty/data/mullvad/mullvad_down.sh'

alias grep='grep --color=auto'
alias ls='lsd -A --color=auto'
alias ll='lsd -lhA --color=auto'
alias hl='rg --passthru'


source "$HOME/.config/fzf/themes/noctalia.sh"
export FZF_DEFAULT_COMMAND='fd --hidden --exclude .git --type f'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"

source -- ~/thirdparty/bin/share/blesh/ble.sh

# Use bash-completion, if available, and avoid double-sourcing
[[ $PS1 &&
  ! ${BASH_COMPLETION_VERSINFO:-} &&
  -f /usr/share/bash-completion/bash_completion ]] &&
    . /usr/share/bash-completion/bash_completion


# Pi
export PATH="/home/dallas/.pi/agent/bin:$PATH"
export QT_QPA_PLATFORMTHEME=qt6ct
