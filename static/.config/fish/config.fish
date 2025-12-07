# vim: set sts=4 sw=4 et foldmethod=marker foldlevel=0:

# [ Fish ] {{{

set -g fish_greeting
set -gx __fish_git_prompt_showdirtystate 1
set -gx __fish_git_prompt_showuntrackedfiles 1
set -gx __fish_git_prompt_showcolorhints 1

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
# -R: Allow raw control chars such as color codes to pass through.
# -F: Quit if output fits on one screen.
# -i: Ignore case unless pattern contains uppercase.
# -n: Suppress line numbers.
# -m: Show a more verbose long prompt.
# --mouse: Enable mouse support.
set -gx LESS "-R -F -i -n -m --mouse"

# }}}

# [ Programming Languages & Tools ] {{{

# Add user apps to $PATH
fish_add_path $HOME/bin
fish_add_path $HOME/.local/bin

# Go - managed by Homebrew
if test -d $HOME/.go
    set -gx GOPATH $HOME/.go
    fish_add_path $GOPATH/bin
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
alias ls="ls --color=auto"
alias la="ls -Ah"
alias ll="ls -Ahl"
alias lt="ls -Ahlrt"

# nth
function nth
    sed -n "$argv[1]p"
end

# rg
alias rg="rg --color=always -C 2"
function rgp
    env rg --json -C 2 $argv | delta
end

# tmux
alias tn="tmux new"
alias ta="tmux attach || tmux new"
alias tl="tmux ls"

# yazi
alias y="yazi"

# }}}
