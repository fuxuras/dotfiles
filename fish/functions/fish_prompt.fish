function fish_prompt
    # Sakura Temple colors – sadece bunlar değişti
    set -l golden_glow ba2636 # ← eski golden_glow artık blood moon
    set -l glowing_white f5f5f5
    set -l subtle_glow 9d9d9d
    set -l green ba2636 # clean git → mat kırmızı
    set -l red e54a5a # dirty git & error → biraz daha açık kırmızı

    # Get current directory
    set -l pwd (prompt_pwd)

    # Git status if in a repo
    set -l git_branch ''
    if git rev-parse --git-dir >/dev/null 2>&1
        set git_branch (git branch 2>/dev/null | sed -n '/\* /s///p')
        if test -n "$git_branch"
            # Check if repo is dirty
            if git diff-index --quiet HEAD -- 2>/dev/null
                set git_branch (set_color $green)" $git_branch"
            else
                set git_branch (set_color $red)" $git_branch"
            end
        end
    end

    # Check last command status
    set -l status_indicator ''
    if test $status -ne 0
        set status_indicator (set_color $red)' failed '
    end

    # Build prompt – tamamen aynı
    echo -n (set_color $subtle_glow)$USER
    echo -n (set_color $glowing_white)'@'
    echo -n (set_color $golden_glow)(cat /etc/hostname 2>/dev/null; or echo "arch")
    echo -n (set_color $glowing_white)' '
    echo -n (set_color $subtle_glow)$pwd
    echo -n $git_branch
    echo -n (set_color normal)
    echo -n $status_indicator
    echo -n (set_color $golden_glow)' > '
    echo -n (set_color normal)
end
