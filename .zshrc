# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="/Users/arturo/.oh-my-zsh"
# ~/.bash_profile is not sourced here: everything it sets (cargo, Coursier,
# ~/.local/bin) already comes from .zshenv, .zprofile or this file.


# Disabled: this points CPATH at the macOS SDK headers, which clang then injects
# into *every* compile — breaking iOS/simulator builds (Xcode, xcodebuild, MCP).
# export CPATH=`xcrun --show-sdk-path`/usr/include
export PATH=/usr/local/bin:$PATH
export PATH="$PATH:/Users/arturo/Library/Application Support/Coursier/bin"
export PATH="$HOME/.pyenv/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"
# --no-rehash: rebuilding shims costs ~0.1s per shell. `pip install` and
# `pyenv install` rehash on their own; run `pyenv rehash` by hand otherwise.
# `pyenv init` itself costs ~60ms and its output only changes with pyenv, so
# it is cached, keyed by the resolved pyenv path (which holds the version):
# an upgrade regenerates it. Delete the cache file to force a refresh.
if (( $+commands[pyenv] )); then
    _pyenv_key="# ${commands[pyenv]:A} init - --no-rehash zsh"
    _pyenv_cache="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/pyenv-init.zsh"
    if ! { read -r _pyenv_line < "$_pyenv_cache" && [[ $_pyenv_line == "$_pyenv_key" ]] } 2>/dev/null; then
        mkdir -p "${_pyenv_cache:h}"
        _pyenv_init=$(pyenv init - --no-rehash zsh) &&
            print -r -- "$_pyenv_key"$'\n'"$_pyenv_init" >| "$_pyenv_cache"
    fi
    [[ -s $_pyenv_cache ]] && source "$_pyenv_cache"
    unset _pyenv_key _pyenv_cache _pyenv_line _pyenv_init
fi
# pyenv-virtualenv's init is off: it cost ~0.1s per shell plus ~56ms before
# every prompt, and no pyenv virtualenvs exist (envs live in conda). To use
# `pyenv activate` again, restore: eval "$(pyenv virtualenv-init -)"

export LD_LIBRARY_PATH=/usr/local/lib:$LD_LIBRARY_PATH
export PKG_CONFIG_PATH=/usr/local/lib/pkgconfig:$PKG_CONFIG_PATH

export NVM_DIR="$HOME/.nvm"
# Sourcing nvm.sh costs ~0.7s per shell. Put the default Node on PATH directly
# and load the real nvm only the first time `nvm` is called.
if [ -s "$NVM_DIR/alias/default" ] && [ -d "$NVM_DIR/versions/node/$(<"$NVM_DIR/alias/default")/bin" ]; then
    export PATH="$NVM_DIR/versions/node/$(<"$NVM_DIR/alias/default")/bin:$PATH"
fi
nvm() {
    unfunction nvm
    [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
    [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
    nvm "$@"
}

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="miloshadzic"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# Reminder: checks GitHub at most every 13 days and costs nothing at startup
# otherwise. Once an update exists, every new tab re-checks (~0.1-0.2s) and
# prints the reminder until `omz update` is run, which resets the clock.
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto     # update automatically without asking
zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

#Git shortcuts
alias gita='git add'
alias gitc='git commit -m'
alias gitt='git tag -a'
alias gitp='git push --follow-tag'
alias gitl='git --no-pager log -15 --oneline --graph'
alias gits='git status --untracked-files=no'
alias gitf='git fetch --all'
alias gitadog='git log --all --decorate --oneline --graph'
alias epita="~/scripts/epita_push_exo.sh"

#Addons shortcuts
alias trel='tree -C -p -L'
alias tre='tree -C -p -L 1 -a'
alias tri='tree -C -p -L 1 -a'

#Builtins shortcuts
alias cdo='cd ~/Documents'
alias cdl='cd ~/Downloads'
alias cdk='cd ~/Desktop'

#Overriding default values of MacOS for compiling C and C++
#alias gcc='/opt/homebrew/bin/gcc'
alias gcc='/opt/homebrew/Cellar/gcc/14.2.0_1'

#alias cc='gcc'
#alias CC='gcc'
#export cc='gcc'
#export CC='gcc'

#GCC and Clang Format special for EPITA
alias cf='clang-format --style=FILE $(find . -type f -name "*.[ch]")'
alias comp='gcc -Wall -Wextra -Werror -std=c99 -pedantic'

alias pip='my-venv/bin/pip3'
alias vim='nvim'

export PGDATA="$HOME/postgres_data"
export PGHOST="/tmp"

# The conda hook starts Python (~0.25s per shell), so it runs the first time
# `conda` is called. Edited by hand: re-running `conda init` puts back the
# eager version between these markers.
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
conda() {
    unfunction conda
    __conda_setup="$('/Users/arturo/miniforge3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
    if [ $? -eq 0 ]; then
        eval "$__conda_setup"
    else
        if [ -f "/Users/arturo/miniforge3/etc/profile.d/conda.sh" ]; then
            . "/Users/arturo/miniforge3/etc/profile.d/conda.sh"
        else
            export PATH="/Users/arturo/miniforge3/bin:$PATH"
        fi
    fi
    unset __conda_setup
    conda "$@"
}
# <<< conda initialize <<<

export CPPFLAGS="-I/opt/homebrew/opt/openjdk@17/include"
export JAVA_PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"

. "$HOME/.local/bin/env"

# Added by Antigravity
export PATH="/Users/arturo/.antigravity/antigravity/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/arturo/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
