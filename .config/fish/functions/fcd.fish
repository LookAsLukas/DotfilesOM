function fcd
    if test -z "$argv[1]" 
        cd (fzd ~)
    else
        cd (fzd $argv[1])
    end
end
