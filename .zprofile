emulate sh
source ~/.profile
emulate zsh

export PATH=/opt/homebrew/bin:$PATH
eval "$(pyenv init --path)"

# >>> coursier install directory >>>
export PATH="$PATH:/Users/arturo/Library/Application Support/Coursier/bin"
# <<< coursier install directory <<<




export JAVA_HOME="/opt/homebrew/opt/openjdk@17"
export PATH="$JAVA_HOME/bin:$PATH"
export M2_HOME="/opt/homebrew/opt/maven"
export PATH="$M2_HOME/bin:$PATH"
