emulate sh
source ~/.profile
emulate zsh

export PATH=/opt/homebrew/bin:$PATH
# pyenv shims for login shells that never read .zshrc (zsh -l -c ...).
# .zshrc runs the full `pyenv init`; `pyenv init --path` here repeated it,
# including a ~0.1s `pyenv rehash`.
export PATH="$HOME/.pyenv/shims:$PATH"

# Coursier's PATH entry comes from ~/.profile above.

export JAVA_HOME="/opt/homebrew/opt/openjdk@17"
export PATH="$JAVA_HOME/bin:$PATH"
export M2_HOME="/opt/homebrew/opt/maven"
export PATH="$M2_HOME/bin:$PATH"
