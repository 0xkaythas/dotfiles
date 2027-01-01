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
end
