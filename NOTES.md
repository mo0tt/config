# Things to remember about this setup

## The files in ~ are links to this repo

`~/.zshrc`, `~/.zprofile`, `~/.zshenv` and `~/.vimrc` are symlinks to the
files here, and so is `~/.vim/colors/bat.vim` (to `bat.vim`). An edit here
is live in the next shell or nvim.

- Checking out another branch in this repo changes the live config.
- Installers that append to `~/.zshrc` (conda init, nvm, pnpm) write through
  the link, so their changes show up in `git status`. One that replaces the
  file instead breaks the link. Restore them from the repo folder with:

      for f in .zshrc .zprofile .zshenv .vimrc; do ln -sf "$PWD/$f" ~/$f; done
      ln -sf "$PWD/bat.vim" ~/.vim/colors/bat.vim

## nvim colors (bat.vim)

`bat.vim` reproduces bat's default dark theme (Monokai Extended) and leaves
the background to the terminal, so it matches Rex and `bat` output.

- **Tree-sitter highlights C, C++, Java, Go, Lua, Vim script, help and
  Markdown**; `.vimrc` turns it on for any filetype with a parser. It is
  what colors function names green and parameters orange. Languages without
  a parser (Python, PHP, shell...) use the regex syntax files and the
  standard groups in `bat.vim`.
- **Parsers beyond nvim's own come from nvim-treesitter** (`main` branch,
  via vim-plug in `.vimrc`; parsers and queries in
  `~/.local/share/nvim/site`). It compiles them with `tree-sitter-cli`
  (`brew install tree-sitter-cli`) and a C compiler.
  - Add a language: `:TSInstall python` (names: `:TSInstall <Tab>`).
  - After `:PlugUpdate` updates nvim-treesitter, run `:TSUpdate`.
  - Its C parser and queries now take priority over nvim's bundled ones;
    C highlighting was checked to be unchanged.
  - `~/.vim/plugged` also holds coc.nvim, vim-fugitive, vim-sensible,
    vim-clang-format, vim-eunuch and vim-speeddating. They are not declared
    in `.vimrc`, so they never load, and `:PlugClean` would delete them.
- **`CSyntaxAfter()` (`~/.vim/plugin/cSyntaxAfter.vim`) is skipped where
  tree-sitter runs**, so its yellow braces no longer appear in C, C++ or
  Java; PHP still gets them.
- **vim-go stops every `.go` file at "Press ENTER"** with "could not find
  'go'": Go is not installed on this Mac. Unrelated to the colors.
- The 2021 jamespwilliams/bat.vim clone this replaced was removed from
  `~/.vim/pack/plugins/start/` on 2026-12-09 (moved to the Trash). Its one
  local tweak, the #252525 background, is in this repo's history at dc88ad4.
- To compare with bat after changing colors, open the same file with
  `bat --style=plain FILE` and in nvim side by side.

## Shell startup is kept fast on purpose

A new Rex tab shows its prompt in ~0.22s (it was ~2.2s); the shell itself
takes ~0.07s. The tricks below are why; each has a catch.

- **nvm loads on first use.** `node`/`npm` come from a PATH entry built from
  `~/.nvm/alias/default`; the real `nvm` loads the first time you type
  `nvm`. That alias must hold a full version (`v22.15.0`). After
  `nvm alias default 22` or `lts/*`, node drops off PATH in new shells:
  set the default to a full version instead.
- **conda loads on first use.** Its hook runs the first time you type
  `conda`. Re-running `conda init` puts back the slow, eager block.
- **pyenv does not rehash at startup.** If a newly installed Python command
  says "not found", run `pyenv rehash`. (`pip install` and `pyenv install`
  rehash on their own.)
- **`pyenv init` output is cached** in `~/.cache/zsh/pyenv-init.zsh`. It
  regenerates by itself when pyenv is upgraded. If pyenv ever acts oddly
  in a new shell, delete that file.
- **pyenv-virtualenv's init is off.** To use `pyenv activate` again,
  uncomment its line in `.zshrc` (it costs ~0.1s per tab and ~56ms per
  prompt).
- **oh-my-zsh update reminders.** It checks GitHub at most every 13 days.
  Once an update exists, every new tab is ~0.2s slower and prints a reminder
  until you run `omz update`.
- **PATH is deduplicated** by `typeset -U path PATH` in `.zshenv`.

## Updating the plugins

- oh-my-zsh: `omz update` (it reminds you every 13 days).
- zsh-autosuggestions is a separate git checkout that `omz update` does not
  touch: `git -C ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions pull`.
  Last updated 2026-12-09 (v0.7.1+, from v0.7.0 of 2021).

## Measuring startup

    time zsh -l -i -c exit                     # whole login shell
    time script -q /dev/null zsh -l -i -c exit # same, with a terminal (runs the omz update check)
    PS4='+%D{%s.%6.} %N:%i> ' zsh -l -i -x -c exit 2> trace.txt   # per-line timestamps

## Open items (as of 2026-12-09)

Shell startup and the nvim colors are done and verified. Ideas not taken up yet:

- vim-go stops every `.go` file at "Press ENTER" (Go is not installed):
  turn off its tool checks, or drop vim-go now that tree-sitter colors Go.
- Decide on the six undeclared plugins in `~/.vim/plugged`: declare the
  wanted ones (e.g. vim-fugitive) in `.vimrc`, remove the rest.
- nvim takes ~200ms to start, with or without nvim-treesitter; `.vimrc`
  itself costs ~13ms, partly a `git config` call at every launch.
- oh-my-zsh's completion-permission check (~13ms) was left on on purpose.
