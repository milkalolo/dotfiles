# Lines configured by zsh-newuser-install
HISTFILE=~/.histzsh
HISTSIZE=10000
SAVEHIST=10000
bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/milka/.zshrc'

autoload -Uz compinit
compinit
# End of lines added by compinstall

# starship prompt
eval "$(starship init zsh)"


echo -ne '\e[2 q'

# ---------- Path ----------------
export PATH="$HOME/.cargo/bin:$PATH"

# aliases
# ---------- Navigation ----------
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias ~='cd ~'

# ---------- Better ls (eza) ----------
alias ls='eza --icons'
alias ll='eza -lah --icons --git'
alias la='eza -a --icons'
alias lt='eza --tree --level=2 --icons'
alias l='eza -1 --icons'

# ---------- cat ----------
alias cat='bat'

# ---------- grep ----------
alias grep='rg'

# ---------- File management ----------
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -Iv'

# ---------- mkdir ----------
alias mkdir='mkdir -pv'

# ---------- Neovim ----------
alias v='nvim'
alias vi='nvim'
alias vim='nvim'
alias n='nvim'

# ---------- Ranger ----------
# alias r='ranger'

# ---------- Git ----------
alias g='git'
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gb='git branch'
alias gco='git checkout'
alias glog='git log --oneline --graph --decorate'

# ---------- Pacman ----------
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias remove='sudo pacman -Rns'
alias search='pacman -Ss'
alias clean='sudo pacman -Sc'

# ---------- Misc ----------
alias c='clear'
alias cll='clear && ll'
alias q='exit'
alias h='history'
alias df='df -h'
alias du='du -sh'
alias free='free -h'


# Unset tmux to nest sessions
unset TMUX
