# Things to remember about this setup

## The files in ~ are links to this repo

`~/.zshrc`, `~/.zprofile` and `~/.zshenv` are symlinks to the files here, so
an edit here is live in the next shell.

- Checking out another branch in this repo changes the live shell config.
- Installers that append to `~/.zshrc` (conda init, nvm, pnpm) write through
  the link, so their changes show up in `git status`. One that replaces the
  file instead breaks the link. Restore it from the repo folder with:

      for f in .zshrc .zprofile .zshenv; do ln -sf "$PWD/$f" ~/$f; done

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
