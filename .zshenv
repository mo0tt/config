# Keep PATH free of duplicates: the startup files add some directories more
# than once. zsh keeps the first copy, which is the one lookup uses anyway.
typeset -U path PATH

. "$HOME/.cargo/env"
