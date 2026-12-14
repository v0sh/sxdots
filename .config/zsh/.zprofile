#!/bin/sh
export EDITOR="nvim"
export TERM="st"
export TERMINAL="st"
export BROWSER="librewolf"

# follow XDG base dir specification
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

# bootstrap .zshrc to ~/.config/zsh/.zshrc, any other zsh config files can also reside here
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

# history files
export LESSHISTFILE="$XDG_CACHE_HOME/less_history"
export PYTHON_HISTORY="$XDG_DATA_HOME/python/history"

# moving other files and some other vars
export XINITRC="$XDG_CONFIG_HOME/x11/xinitrc"
export XPROFILE="$XDG_CONFIG_HOME/x11/xprofile"
# export XRESOURCES="$XDG_CONFIG_HOME/x11/xresources" 
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc-2.0" 
export FFMPEG_DATADIR="$XDG_CONFIG_HOME/ffmpeg"

export FZF_DEFAULT_OPTS="--style minimal --color 16 --layout=reverse --height 30% --preview='bat -p --color=always {}'"
export FZF_CTRL_R_OPTS="--style minimal --color 16 --info inline --no-sort --no-preview"

# colored less + termcap vars
export LESS_TERMCAP_mb="$(printf '%b' '')"
export LESS_TERMCAP_md="$(printf '%b' '')"
export LESS_TERMCAP_me="$(printf '%b' '')"
export LESS_TERMCAP_so="$(printf '%b' '<MousePress(2)>')"
export LESS_TERMCAP_se="$(printf '%b' '')"
export LESS_TERMCAP_us="$(printf '%b' '')"
export LESS_TERMCAP_ue="$(printf '%b' '')"

# Set XDG_RUNTIME_DIR (Pipewire)
export XDG_RUNTIME_DIR=/run/user/`id -u`

export ENV="$HOME/.config/zsh/.zshrc"

# Add ~/.local/bin to PATH
export PATH="${PATH}:${HOME}/.local/bin/"

# Run xinit at login
if [ -z $DISPLAY ] && [ $(tty) = /dev/tty1 ]; then
    startx
fi
