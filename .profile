#!/bin/sh
# Set XDG_RUNTIME_DIR (Pipewire)
export XDG_RUNTIME_DIR=/run/user/`id -u`

# Load ~/.ashrc
export ENV="$HOME/.ashrc" 

# Add ~/.local/bin to PATH
export PATH="${PATH}:${HOME}/.local/bin/"

# Run xinit at login
if [ -z $DISPLAY ] && [ $(tty) = /dev/tty1 ]; then
    startx
fi
