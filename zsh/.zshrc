# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Note: since you're using starship, ZSH_THEME should be empty
ZSH_THEME=""

COMPLETION_WAITING_DOTS="true"

# History settings
HIST_STAMPS="yyyy-mm-dd"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_VERIFY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS

# Plugins: zsh-autocomplete conflicts with zsh-autosuggestions and
# fast-syntax-highlighting is redundant with zsh-syntax-highlighting.
# Both are installed by setup-zsh.sh but left disabled here.
plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
    fzf
    npm
    node
)

source "$ZSH/oh-my-zsh.sh"

export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
    export EDITOR='vim'
else
    export EDITOR='nvim'
fi

# PATH — only include directories that actually exist
for dir in \
    "$HOME/.local/bin" \
    "$HOME/bin" \
    "$HOME/scripts" \
    "$HOME/.npm-global/bin" \
    "$HOME/.cargo/bin"; do
    [[ -d "$dir" && ":$PATH:" != *":$dir:"* ]] && export PATH="$dir:$PATH"
done
unset dir
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Personal aliases
alias vim="nvim"
alias zshconfig="nvim ~/.zshrc"
alias ohmyzsh="nvim ~/.oh-my-zsh"
alias nvimold="NVIM_APPNAME=old_vim nvim"
alias ll="ls -alF"
alias la="ls -A"
alias l="ls -CF"
alias ..="cd .."
alias ...="cd ../.."

# Git (frequent commands from history)
alias gs="git status"
alias ga="git add"
alias gaa="git add --all"
alias gd="git diff"
alias gc="git commit"
alias gcm="git commit -m"
alias gcam="git commit --amend --no-edit"
alias gp="git push"
alias gl="git log --oneline --graph --decorate"

# Tmux
alias ta="tmux attach-session"
alias tl="tmux list-sessions"

# Audio card profiles
alias speakers='pactl set-card-profile alsa_card.pci-0000_00_1f.3-platform-skl_hda_dsp_generic "HiFi (HDMI1, HDMI2, HDMI3, Mic1, Mic2, Speaker)"'
alias headphones='pactl set-card-profile alsa_card.pci-0000_00_1f.3-platform-skl_hda_dsp_generic "HiFi (HDMI1, HDMI2, HDMI3, Headphones, Mic1, Mic2)"'

# NVIDIA / GPU passthrough
alias nvfusers='lsof /dev/nvidia*'
alias nvidia-status='~/scripts/gpu/nvidia_status.sh'
alias gpu-detach='~/scripts/gpu_detach.sh'
alias gpu-attach='~/scripts/gpu_attach.sh'
alias nvidia-disable='~/scripts/gpu_detach.sh'
alias nvidia-enable='~/scripts/gpu_attach.sh'

# Apps
alias mine="java -jar ~/Downloads/minecaraft/SKlauncher-3.2.18.jar"
alias lglass="/home/omega/projects/looking-glass-B7/client/build/looking-glass-client -C ~/.config/looking-glass/main.ini"
alias windows="lglass"
alias adbd="adb devices"
alias va="source .venv/bin/activate"

# Starship prompt (should be last)
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
fi

# fzf shell integration
if command -v fzf >/dev/null 2>&1; then
    source <(fzf --zsh)
fi

# Custom functions
mcd() {
    mkdir -p "$1" && cd "$1"
}

extract() {
    if [ -f "$1" ]; then
        case "$1" in
            *.tar.bz2)   tar xvjf "$1"    ;;
            *.tar.gz)    tar xvzf "$1"    ;;
            *.bz2)       bunzip2 "$1"     ;;
            *.rar)       unrar x "$1"     ;;
            *.gz)        gunzip "$1"      ;;
            *.tar)       tar xvf "$1"     ;;
            *.tbz2)      tar xvjf "$1"    ;;
            *.tgz)       tar xvzf "$1"    ;;
            *.zip)       unzip "$1"       ;;
            *.Z)         uncompress "$1"  ;;
            *.7z)        7z x "$1"        ;;
            *)           echo "don't know how to extract '$1'..." ;;
        esac
    else
        echo "'$1' is not a valid file!"
    fi
}

ropper() {
    /home/omega/clones/Ropper/.venv/bin/python /home/omega/clones/Ropper/Ropper.py "$@"
}

clean_downloads() {
    python "$HOME/scripts/clean_folder/sort_downloads.py"
}

# Run AppImages with Wayland + software rendering fallbacks
appimage() {
    QT_QPA_PLATFORM='wayland;xcb' WEBKIT_DISABLE_DMABUF_RENDERER=1 "$@"
}

# >>> Photon CLI >>>
case ":$PATH:" in
  *:'/home/omega/.photon/bin':*) ;;
  *) export PATH="$PATH":'/home/omega/.photon/bin' ;;
esac
# <<< Photon CLI <<<
