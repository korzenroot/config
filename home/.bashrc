# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
PS1='[\u@\h \W]\$ '

export PATH="$HOME/.local/bin:$PATH"
export TERM=xterm-256color
cam() {
    PIPEWIRE_PROPS=target.object=input.source scrcpy --audio-source=mic-unprocessed --camera-fps=60 --camera-size=$1 --capture-orientation=$2 --no-window --v4l2-sink=/dev/video0 --video-source=camera
}
mic() {
    PIPEWIRE_PROPS=target.object=input.source scrcpy --audio-source=mic-unprocessed --no-window
}
alias fastfetch='hyfetch'
