/opt/homebrew/bin/brew shellenv fish | source
# fish_add_path skips missing dirs (mysql@8.0 only on pro)
fish_add_path -g ~/.local/bin /opt/homebrew/opt/mysql@8.0/bin /opt/homebrew/opt/gnu-sed/libexec/gnubin

set -gx EDITOR nvim

test -f ~/Downloads/google-cloud-sdk/path.fish.inc; and source ~/Downloads/google-cloud-sdk/path.fish.inc

if status is-interactive
    set -g fish_greeting

    # Symfony
    abbr -a sf symfony
    abbr -a sfc 'symfony console'
    abbr -a sfproxy 'symfony local:proxy:start'
    abbr -a sflog 'symfony server:log'
    abbr -a sfserve 'symfony serve -d'
    abbr -a sfstop 'symfony server:stop'

    # Git
    abbr -a gs 'git status'
    abbr -a gpl 'git pull'
    abbr -a g-am 'git commit -am'
    abbr -a gp 'git push'
    abbr -a gc 'git checkout'
    abbr -a gcb 'git checkout -b'
    abbr -a shb 'git rev-parse --abbrev-ref HEAD'
    abbr -a gcmpl 'git checkout main && git pull'

    alias ls 'eza --icons=always -F -a -1'
    alias lst tree
    alias cat bat

    zoxide init fish --cmd cd | source
    fzf --fish | source
    atuin init fish | source
    starship init fish | source
    command -q wt; and wt config shell init fish | source
end
