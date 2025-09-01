if ! status is-interactive
    return
end

fish_config theme choose Dracula
set -gx PATH $HOME/.local/bin $PATH \
    /mnt/windows/Users/ad/ccccc/Sanity \
    $HOME/Telegram \
    /usr/lib/emsdk \
    /usr/lib/emsdk/upstream/emscripten

alias runc="bash ~/scripts/runc.sh"
alias mkcfile="cat ~/scripts/template.c >"
alias sanity="/mnt/windows/Users/ad/ccccc/Sanity/sanity"
alias fzd="bash ~/scripts/fzd.sh"
alias tt="touchtoggle"
alias h="Hyprland"

set -gx HYPRCONFIG $HOME/.config/hypr/hyprland.conf
set -gx WINUSER /mnt/windows/Users/ad/

zoxide init fish | source
