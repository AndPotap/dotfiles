function findd {
    find . | grep -i ${@}
}
alias alacritty="$HOME/alacritty/target/release/alacritty"
alias py='python3'
alias act='source .venv/bin/activate'
alias vc='nvim /tmp/command.txt'
alias vi='nvim'
alias vim='nvim'
alias dot='cd ~/dotfiles'
alias rcf="ruff check --fix"
alias luap='cd ~/dotfiles/.config/nvim/lua/ap'
alias rm='rm -I'
alias mv='mv -i'
alias c='clear'
alias ls='ls --color'
alias lsnc='ls --color=never'
alias lsa='ls --color -a'
alias lst='ls --color -t'
alias lsl='ls --color -l'
alias sync='$HOME/bin/sync'
alias myip='curl ifconfig.me'

# Shortcuts to proyects
alias pro='cd ~/r-roulette-gps'
alias not='cd ~/notes && gp'
alias dot='cd ~/dotfiles'

# TMUX aliases
alias tls='tmux ls'
alias tkill='tmux kill-session -t'
alias tas='tmux attach-session -t'
alias tn='tmux new -s'
alias ta='tmux a'

# Linux only aliases
alias grep='grep --color=auto'
alias upd='sudo apt-get update -y && sudo apt-get upgrade -y'
alias shut='sudo shutdown -h now'
alias restart='sudo shutdown -r now'
alias pic='eog'

# Git aliases
alias gac='git add . && git commit'
alias gapp='git add . && git commit -m "Added" && git pull && git push'
alias gp='git pull'
alias gh='git push'
alias gpp='git pull && git push'
alias gs='clear && git status'
alias gc='git commit'
alias ga='git add'
alias gd='git diff'
alias grr='git reset --hard & git fetch --all & git pull'
alias gsg='gpustat -cpu'

# Computer specific aliases
alias white='totem ~/Videos/white.mp4'
alias zpa="zathura $HOME/Documents/Books/Reading/Mastering_Regular_Expressions,.pdf & "
alias dpp='cd ~/Documents/Papers/projects'
alias dpr='cd ~/Documents/Papers/reading'
alias dbr='cd ~/Documents/Books/Reading'
alias hpc='ssh-keygen -f "$HOME/.ssh/known_hosts" -R "gw.hpc.nyu.edu" & ssh hpc'
function BranchGit {
    echo "Branch named ${1}"
    git push origin HEAD:${1}
    git branch --set-upstream-to=origin/${1} ${1}
    git push --set-upstream origin ${1}
}
function ExpandArXiv {
    # $1 = 2103.00020  # arXiv file
    # $2 = clip  # name of folder to create
    echo "Expanding arXiv source for paper ${2}"
    mkdir ${2}
    mv ${1} ${2}.tar
    mv ${2}.tar ${2}/
    cd ${2}/
    tar -xf ${2}.tar
    rm ${2}.tar
    cd ..
}
function venv {
    source $HOME/venv/$1/bin/activate
    alias py=$HOME/venv/$1/bin/python3
}
function set_venv {
    echo "export VENV=${1}" > $HOME/venv/state.sh
}
function gpgA {
    touch ${1}
    gpg -r AndPotap -ae ${1}
    mv "${1}.asc" "${1}.gpg"
    rm ${1}
}

# box-color          show current color
# box-color 172      set color
# box-color --pick   show swatch and choose interactively
# box-color --reset  delete the file; next interactive shell asks again
function box-color {
    case "${1:-}" in
        "")
            printf 'BOX_COLOR=%s %s(sample)%s  file: %s\n' \
                "${BOX_COLOR:-unset}" "$(tput setaf "${BOX_COLOR:-73}")" "$(tput sgr0)" "$BOX_COLOR_FILE"
            return 0 ;;
        --pick)
            box_color_pick ;;
        --reset)
            command rm -f "$BOX_COLOR_FILE" && echo "Removed $BOX_COLOR_FILE"
            return 0 ;;
        *)
            if [[ "$1" =~ ^[0-9]+$ ]] && [ "$1" -le 255 ]; then
                echo "$1" > "$BOX_COLOR_FILE"
            else
                echo "Usage: box-color [0-255 | --pick | --reset]" >&2
                return 1
            fi ;;
    esac
    # Re-apply to this shell (bash_prompt is unset after load, so re-source)
    # and to the tmux status bar if we are inside tmux.
    # source "$HOME/.bashrc"
    # if [ -n "$TMUX" ]; then
    #     tmux set -g status-bg "colour${BOX_COLOR}"
    # fi
}
function sGPU {
    export CUDA_VISIBLE_DEVICES=${1}
    echo $CUDA_VISIBLE_DEVICES
}
alias randomGPU='export CUDA_VISIBLE_DEVICES=$((( RANDOM % 8 ))) && echo $CUDA_VISIBLE_DEVICES'
alias GPU='echo $CUDA_VISIBLE_DEVICES'
