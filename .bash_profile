# This file is sourced by bash for login shells. It is not sourced for interactive shells.

source "$HOME/.commonprofile"

# Custom PATH locations that are device specific
[[ -s "$HOME/.bash_profile.local" ]] && source "$HOME/.bash_profile.local"

# bash reads only one startup file per shell type, so pull the interactive setup in here.
# shortcut: non-login interactive bash (e.g. `bash -i` from a GUI) relies on an inherited PATH, same as zsh
[[ -s "$HOME/.bashrc" ]] && source "$HOME/.bashrc"
