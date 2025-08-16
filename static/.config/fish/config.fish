# vim: set sts=4 sw=4 et foldmethod=marker foldlevel=0:

# [ Fish ] {{{

set -g fish_greeting
set -gx __fish_git_prompt_showdirtystate 1
set -gx __fish_git_prompt_showcolorhints 1

# !!
function last_history_item
    echo $history[1]
end
abbr -a !! --position anywhere --function last_history_item

# !$
function last_history_arg
    echo $history[1] | read -t -a args
    echo args[-1]
end
abbr -a !\$ --position anywhere --function last_history_arg

# }}}

# [ Homebrew ] {{{

# Setup Homebrew env vars
if test -e /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv | source
end

# Completions
if test -d /opt/homebrew/share/fish/completions
    set -p fish_complete_path /opt/homebrew/share/fish/completions
end
if test -d /opt/homebrew/share/fish/vendor_completions.d
    set -p fish_complete_path /opt/homebrew/share/fish/vendor_completions.d
end

# }}}

# [ Environment Variables ] {{{

# Set defaults
set -gx EDITOR "nvim"
set -gx MANPAGER "nvim +Man!"
set -gx PAGER "less"

# Set config directory
set -gx XDG_CONFIG_HOME $HOME/.config

# Set flags for `less`
set -gx LESS "-R -n --mouse"

# }}}

# [ Programming Languages & Tools ] {{{

# User scripts and apps
fish_add_path $HOME/bin

# Go - managed by Homebrew
if test -d $HOME/.go
    set -gx GOPATH $HOME/.go
    fish_add_path $GOPATH/bin
end

# Pyenv - managed by Homebrew
if command -q pyenv
    pyenv init - fish | source
end

# Rust - managed by rustup
if test -d $HOME/.cargo/bin
    fish_add_path $HOME/.cargo/bin
end

# }}}

# [ Aliases ] {{{

# NOTE: The `alias` command just makes functions in fish. Fish has no
# separate concept of an "alias".

# cheat.sh
function cheat
    curl -Ls cheat.sh/$argv[1] | $PAGER
end

# lazygit
alias lg="lazygit"

# ls
alias ls="ls -G"
alias la="ls -GAh"
alias ll="ls -GAhl"
alias lt="ls -GAhlrt"

# nth
function nth
    sed -n "$argv[1]p"
end

# rg
function rg
    env rg --json -C 2 $argv | delta
end

# tmux
alias tn="tmux new"
alias ta="tmux attach || tmux new"
alias tl="tmux ls"

# yazi
alias y="yazi"

# }}}
