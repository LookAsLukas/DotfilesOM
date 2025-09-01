function fish_prompt
    printf "%s%s%s@%s " (set_color bf90bf) $USER (set_color normal) $hostname
    
    set PTH (string replace -r '^\/home\/lookaslukas' '~' $PWD)
    set PTH (string match -rg '(.*\/)?(.*)' $PTH)[-1]
    if [ "$PTH" = "" ]
        set PTH "/"
    end
    if ! [ "$PLEN" = "" ]
        set PTH (string match -r ".{0,$PLEN}" $PTH)
    end
    set_color afaf60
    echo -n "[$PTH]"
    set_color normal

    set GITB (git rev-parse --abbrev-ref HEAD 2>/dev/null)
    if [ "$status" = "0" ]
        set_color 9090df
        echo -n " ($GITB)"
        set_color normal
    end

    echo ' $> '
end
