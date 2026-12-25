## ───────╮
## bashrc │
## ───────┴─────────────────────────────────────────────────────────────────────
## Table of Contents

## 1.INTERACTIVE-SHELL

case $- in
    *i*) ;;
    *) return ;;
esac


## ─────────────────────────────────────────────────────────────────────────────


## 2.PROMPT

## Load the customized shell prompt
[[ -e "$XDG_CONFIG_HOME/shell/bash/crosh-prompt.bash" ]] && . "$XDG_CONFIG_HOME/shell/bash/crosh-prompt.bash"
## Prompt command
PROMPT_COMMAND="history -a; history -n; __zoxide_hook"

export XCURSOR_THEME="$(printf '%s\n' /usr/share/icons/*/cursors | awk -F/ '{print $(NF-1)}' | shuf -n 1)"


## ─────────────────────────────────────────────────────────────────────────────
## 3.ALIASES
## 4.HISTORY
## 5.BUILT-IN COMMANDS 
## 6.FZF
## 7.PERSONAL-KEYBINDINGS 
## 8.CUSTOM-FUNCTIONS 
## 9.LITTLE-STUFF


## ─────────────────────────────────────────────────────────────────────────────
## 1.INTERACTIVE-SHELL



## ─────────────────────────────────────────────────────────────────────────────
## 2.PROMPT



## ─────────────────────────────────────────────────────────────────────────────
## 3.ALIASES

## Specific aliases for bash
alias \
    sbash="source $XDG_CONFIG_HOME/shell/bash/.bashrc" \
    nbash="nvim $XDG_CONFIG_HOME/shell/bash/.bashrc"

## Load personal alias file
source $HOME/.config/aliasrc


## ─────────────────────────────────────────────────────────────────────────────
## 4.HISTORY

HISTSIZE=10000                                  # The number of lines to keep in memory for the current session.
HISTFILESIZE=20000                              # The maximum number of lines contained in the history file.
HISTFILE="$XDG_CACHE_HOME/bash_history"         # Location of the shell history file.
HISTIGNORE="ls:lsa:lsaa:pwd:cd:c:clear:history" # Commands to ignore in the history file.
HISTCONTROL=ignoreboth:erasedups                # Ignore and remove duplicate history commands in the history file.
# HISTTIMEFORMAT="$(echo -e '\e[32m%d-%m  \e[0m')"    # Display the date by the commands in the history file. (Green dd-mm format)
HISTTIMEFORMAT=$'\e[32m%d-%m  \e[0m'


## ─────────────────────────────────────────────────────────────────────────────
## 5.BUILT-IN COMMANDS 

## No need to write "cd" to move to a dirictory.
shopt -s autocd

## When using "cd", autocorrect spelling mistakes.
shopt -s cdspell

## Bash checks the window size after each external (non-builtin) command
## and, if necessary, updates the values of LINES and COLUMNS.
shopt -s checkwinsize

## Yet another option for checking spelling mistakes for directories.
shopt -s dirspell

## Enable path name expansion.
shopt -s extglob

## Append to the Bash history file, rather than overwriting it.
shopt -s histappend

## Print history commands first to the readline (prompt) before executing it.
shopt -s histverify

## multi-line commands are saved to the history with embedded newlines rather than
## using semicolon separators where possible. ( In combination with cmdhist. ENABLED by DEFAULT )
shopt -s lithist

## Case-insensitive globbing (used in pathname expansion)
shopt -s nocaseglob


## ─────────────────────────────────────────────────────────────────────────────
## 6.FZF

# if [ -d "$HOME/.config/fzf" ]; then
#     FZF_OPTS=""
#     for file in "$HOME/.config/fzf"/*.bash; do
#         [ -r "$file" ] && FZF_OPTS+=" $(cat "$file" | tr '\n' ' ')"
#     done
#     export FZF_DEFAULT_OPTS="$FZF_OPTS"
# fi 
# eval "$(fzf --bash)"
# FZF_DEFAULT_COMMAND="fd --hidden --ignore-case --follow --strip-cwd-prefix=always --type f"


## ─────────────────────────────────────────────────────────────────────────────
## 7.PERSONAL-KEYBINDINGS 

## UNBINDINGS 
stty -ixon     # Disable 'Software Flow Control' (CTRL + S/Q)
bind -r '\C-f' # Disable forward-char
bind -r '\C-n' # Disable next-history

## BINDINGS
bind -x '"\C-h": interactive_shell_history'
bind -x '"\C-f": "$XDG_CONFIG_HOME/fzf/start-list.sh"'
bind -x '"\C-p": edit_system_todos'


## ─────────────────────────────────────────────────────────────────────────────
## 8.CUSTOM-FUNCTIONS 

## Load customized functions for the shell.
for file in "$XDG_CONFIG_HOME"/shell/functions/*; do
    [[ -x "$file" ]] && source "$file"
done


## ─────────────────────────────────────────────────────────────────────────────
## 9.LITTLE-STUFF

## Load zoxide. This is a handy program to change directories.
eval "$(zoxide init bash)"

## Speed up the input rate of the keyboard
xset r rate 300 50

eval "$(luarocks path --local)"

export GH_TOKEN="$(pass github/token)" # Github
# export CROC_SECRET="$(pass croc/secret)"

files=("$HOME/Downloads/fallout"/*/*.png)
if [[ -e "${files[0]}" ]]; then
    # Kies een willekeurige index uit de totale lengte van de array
    random_file="${files[RANDOM % ${#files[@]}]}"
    ln -sf "$random_file" "$HOME/.config/kitty/current_fallout.png"
fi


# fzf-cmd() {
#     # Start een lege fzf prompt
#     true | fzf --prompt="Voer commando in > " \
#                --bind="enter:execute(eval {q})" \
#                --preview="eval {q} 2>&1" \
#                --preview-window="down:50%:wrap"
# }
# bind '"\el": "fzf-cmd\n"'
