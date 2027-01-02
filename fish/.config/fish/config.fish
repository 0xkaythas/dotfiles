set -g fish_greeting

if status is-interactive
    fastfetch

    starship init fish | source
    zoxide init fish | source
    atuin init fish --disable-up-arrow | source

    set -gx EDITOR nvim
    set -gx FZF_DEFAULT_COMMAND 'fd --type f --strip-cwd-prefix --hidden --follow --exclude .git'
    set -gx FZF_ALT_C_COMMAND 'fd --type d --strip-cwd-prefix --hidden --follow --exclude .git'
    set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --level=2 --icons --color=always {} | head -200'"

    fzf --fish | source

    function y
        set tmp (mktemp -t "yazi-cwd.XXXXXX")
        yazi $argv --cwd-file="$tmp"
        if read -z cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
            builtin cd -- "$cwd"
        end
        rm -f -- "$tmp"
    end

    alias ls="eza --icons"
    alias ll="eza -la --icons --git"
    alias cat="bat"
    alias lg="lazygit"
    alias v="nvim"
    alias youtube="ytfzf"
    alias helpme="bat ~/dotfiles/README.md"
    alias stack="bat ~/dotfiles/STACK.md"
    alias weather="curl -s 'wttr.in/?format=3'"
    alias weather-full="curl -s 'wttr.in'"
    alias gpu-int="sudo envycontrol -s integrated"
    alias gpu-hyb="sudo envycontrol -s hybrid"
    alias lab="ssh -p 22220 black@localhost"
    alias lab-up="nohup quickemu --vm ~/VMs/archlinux-latest.conf >/dev/null 2>&1 & disown"
    alias lab-gui="quickemu --vm ~/VMs/archlinux-latest.conf"

    function sc
        set query (string join " " $argv)
        set choices (yt-dlp "scsearch20:$query" --flat-playlist --print "%(title)s [%(uploader)s] ### %(webpage_url)s" 2>/dev/null | fzf --multi --prompt=" ❯ " --delimiter=" ### " --with-nth=1)
        if test -n "$choices"
            set urls
            for line in $choices
                set -a urls (string split " ### " "$line")[2]
            end
            echo ""
            mpv --no-video --msg-level=all=no,statusline=status --term-status-msg='▶ ${media-title}  [${time-pos}/${duration}]  [${audio-params/samplerate}Hz]  vol:${volume}%' $urls
        end
    end
    function wall
        if test -z "$argv[1]"
            echo "Використання: wall <шлях_до_картинки>"
            return 1
        end
        set img (realpath "$argv[1]")
        magick "$img" -blur 0x25 -fill black -colorize 35% ~/Pictures/wall-blur.jpg
        awww img --namespace desktop "$img" --transition-type grow --transition-fps 60
        pkill swaybg
        nohup swaybg -i ~/Pictures/wall-blur.jpg >/dev/null 2>&1 & disown
    end
end
