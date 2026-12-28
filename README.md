# Please Don't Steal My API Keys

Dotfiles managed with [`yadm`](https://yadm.io). The yadm worktree is `$HOME`, so every tracked path in this repo
maps to the same path in your home directory.

Secrets and per-machine settings stay untracked. The tracked configs source files that you keep out of git:
`.zshrc.local`, `.bashrc.local`, `.zsh_aliases.local`, `.bash_aliases.local`, `~/.gitconfig.local`, `~/.gitconfig.out`.

## Setup

### New machine

`setup.sh` downloads `yadm` to a temp directory and clones this repo into `$HOME` with `--bootstrap`:

```bash
bash setup.sh
```

The bootstrap script (`.config/yadm/bootstrap`) runs once after cloning and does the following:

- initializes git submodules
- creates `~/.cache` and `~/.config` with mode 700
- hides `README.md` and `setup.sh` in `$HOME` on macOS
- runs `anyenv install --init` and clones the `anyenv-update` plugin
- clones oh-my-zsh into `~/.oh-my-zsh`
- installs `git-extras` into `~/.local`
- reads `YADM_CLASS` into `yadm config local.class`, then runs `yadm alt`

Export the class first so the right files are linked:

```bash
export YADM_CLASS=Work   # Personal, Work or Server
bash setup.sh
```

`setup.sh` deletes its temp clone, so no `yadm` is left on your `PATH`. The submodule at `.local/source/yadm` holds
the script; run it as `~/.local/source/yadm/yadm` or install yadm with Homebrew.

### Set the class later

```bash
yadm config local.class Personal
yadm alt
```

### Refresh an existing machine

```bash
cd "$HOME"
yadm pull
yadm submodule update --recursive --init
yadm alt
```

`yadm pull` triggers `.config/yadm/hooks/post_pull`, which reruns `yadm alt`.

### Homebrew

Bootstrap does not install Homebrew and does not read the Brewfiles. Apply the one for your class yourself:

```bash
brew bundle --file ~/Documents/Configs.macOS/Brewfile-Work
```

## Repository layout

| Path | Contents |
| --- | --- |
| `.zshrc`, `.zprofile` | zsh startup; `.zshrc` sources the `.local` overrides, then `.commonaliases`, git-extras completion, zsh-autopair and oh-my-zsh |
| `.bash_profile`, `.bashrc` | bash startup; `.bash_profile` sources `.commonprofile` and then `.bashrc`, which sources the `.local` overrides, `.commonaliases` and OrbStack, and sets the history options |
| `.commonprofile` | `PATH` entries (`homebrew`, `~/.local/bin`, `~/.anyenv/bin`) and `anyenv` init. Sourced by `.zprofile` and `.bash_profile`, not by `.zshrc` or `.bashrc` |
| `.commonaliases` | aliases shared by both shells, e.g. `git` with auto `status`. Sourced by `.zshrc` and `.bashrc` |
| `.gitconfig`, `.gitignore`, `.gitattributes`, `.gitmessage` | git config, includes `~/.gitconfig.local` and `~/.gitconfig.out`, plist diff driver, commit template |
| `.config/yadm/` | `bootstrap`, `config` (git settings for the yadm repo), `hooks/post_pull`, `ignore` (excludes file) |
| `.config/zsh/custom/` | `ZSH_CUSTOM` directory, holds the `allejo` theme |
| `.config/borders`, `.config/gh`, `.config/raycast` | JankyBorders, GitHub CLI, Raycast script commands |
| `.local/source/` | vendored tools as submodules: `yadm`, `git-extras`, `zsh-autopair` |
| `.local/bin/` | on `PATH` through `.commonprofile` |
| `.anyenv` | anyenv submodule, version managers install under it |
| `Documents/Configs.macOS/` | Brewfile per class, BetterTouchTool preset, iTerm2 settings |
| `Documents/Configs.Windows/` | AutoHotkey config, Synergy config, PowerShell profile |
| `Library/Application Support/` | Sublime Text and Sublime Merge user packages |
| `setup.sh`, `README.md` | repo files, hidden in `$HOME` by bootstrap |

## Alternative files

A trailing `##conditions` in a file name marks it as a yadm alternate. `yadm alt` links the file to the same path
without the suffix when every condition matches the current host, and skips it otherwise.

| Suffix | Matches |
| --- | --- |
| `##os.Darwin`, `##os.MinGW` | operating system, from `uname -s` |
| `##class.Work`, `##class.Personal` | value of `yadm config local.class` |
| `##template` | runs the file through the yadm template engine |

Conditions combine with commas. `.aerospace.toml##template,os.Darwin` becomes `~/.aerospace.toml` on macOS only, so
that generated file is listed in `.config/yadm/ignore` to keep it out of git.

`.config/yadm/config` sets `yadm.auto-alt = false`. Run `yadm alt` by hand after you edit or add an alternate.

## Committing changes

Treat `yadm` like git in the directory that holds your home files:

```bash
yadm status
yadm add .zshrc
yadm commit
yadm push
```

Submodule work needs two commits: commit inside `.local/source/<tool>`, then commit the updated pointer with
`yadm add .local/source/<tool>`.

`.config/yadm/config` turns off `commit.gpgsign` for this repo.

## Private dotfiles

The `yadm-p` alias points yadm at a second repo, keeping proprietary files out of this one:

```bash
alias yadm-p='yadm -Y ~/.config/yadm-private --yadm-data ~/.local/share/yadm-private'
```
