# Keep non-interactive shells (ssh host <cmd>, scp) from loading anything
[[ $- != *i* ]] && return

# Custom PATH locations that are device specific
[[ -s "$HOME/.bashrc.local" ]] && source "$HOME/.bashrc.local"

# Custom Aliases
[[ -s "$HOME/.bash_aliases.local" ]] && source "$HOME/.bash_aliases.local"
[[ -s "$HOME/.commonaliases" ]] && source "$HOME/.commonaliases"

# Setup terminal tools
source "$HOME/.orbstack/shell/init.bash" 2>/dev/null || :

# History: keep every session's commands, without the duplicates
HISTSIZE=10000
HISTFILESIZE=20000
HISTCONTROL=ignoreboth:erasedups
shopt -s histappend
PROMPT_COMMAND="history -a;${PROMPT_COMMAND:-}"
