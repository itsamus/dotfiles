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
[[ -e "$XDG_CONFIG_HOME/bash/crosh-prompt.bash" ]] && . "$XDG_CONFIG_HOME/bash/crosh-prompt.bash"

# if [ "$EUID" -ne 0 ]; then
#     source ~/.profile
# fi




# # #0000AA
# blue_dir="\[\033[34m\]"
#
# # #ff5e5e
# red_dot="\[\033[38;2;255;94;94m\]"
#
# reset="\[\033[0m\]"
#
# if [ "$EUID" -ne 0 ]; then
#     export PS1="${red_dot}.${reset}${blue_dir}\W${reset} \$ "
# else
#     export PS1="${red_dot}.${reset}${blue_dir}\W${reset} # "
# fi
# PS1='\[\e[34m\]\u@\h:\w\$\[\e[0m\] '
# PROMPT_COMMAND="history -a; history -n; __zoxide_hook; set_custom_prompt"

## Prompt command
# PROMPT_COMMAND="history -a; history -n; __zoxide_hook"

# export XCURSOR_THEME="$(printf '%s\n' /usr/share/icons/*/cursors | awk -F/ '{print $(NF-1)}' | shuf -n 1)"


## ─────────────────────────────────────────────────────────────────────────────
## 3.ALIASES

# Specific aliases for bash
alias \
    sbash="source $XDG_CONFIG_HOME/bash/.bashrc" \
    nbash="nvim $XDG_CONFIG_HOME/bash/.bashrc"

## Load personal alias file
. "$HOME/.config/aliasrc"


## ─────────────────────────────────────────────────────────────────────────────
## 4.HISTORY

# The number of lines to keep in memory for the current session.
HISTSIZE=10000

# The maximum number of lines contained in the history file.
HISTFILESIZE=20000

# Location of the shell history file.
HISTFILE="$XDG_CACHE_HOME/bash_history"

# Commands to ignore in the history file.
HISTIGNORE="ls:lsa:lsaa:pwd:cd:c:clear:history"

# Ignore and remove duplicate history commands in the history file.
HISTCONTROL=ignoreboth:erasedups

# Display the date by the commands in the history file. (Green dd-mm format)
# HISTTIMEFORMAT="$(echo -e '\e[32m%d-%m  \e[0m')"
HISTTIMEFORMAT=$'\e[32m%d-%m  \e[0m'


## ─────────────────────────────────────────────────────────────────────────────
## 5.BUILT-IN-COMMANDS

# No need to write "cd" to move to a dirictory.
shopt -s autocd

# When using "cd", autocorrect spelling mistakes.
shopt -s cdspell

# Bash checks the window size after each external (non-builtin) command
# and, if necessary, updates the values of LINES and COLUMNS.
shopt -s checkwinsize

# Yet another option for checking spelling mistakes for directories.
shopt -s dirspell

# Enable path name expansion.
shopt -s extglob

# Append to the Bash history file, rather than overwriting it.
shopt -s histappend

# Print history commands first to the readline (prompt) before executing it.
shopt -s histverify

# multi-line commands are saved to the history with embedded newlines rather than
# using semicolon separators where possible. ( In combination with cmdhist. ENABLED by DEFAULT )
shopt -s lithist

# Case-insensitive globbing (used in pathname expansion)
shopt -s nocaseglob


## ─────────────────────────────────────────────────────────────────────────────
## 6.CUSTOM-FUNCTIONS

# Load customized functions for the shell.
for file in "$XDG_CONFIG_HOME"/bash/functions/*; do
    [[ -x "$file" ]] && source "$file"
done


## ─────────────────────────────────────────────────────────────────────────────
## 7.PERSONAL-KEYBINDINGS

# UNBINDINGS
stty -ixon     # Disable 'Software Flow Control' (CTRL + S/Q)
bind -r '\C-f' # Disable forward-char
bind -r '\C-n' # Disable next-history

# BINDINGS
bind -x '"\C-h": interactive_shell_history'
bind -x '"\C-f": "$XDG_CONFIG_HOME/fzf/start-list.sh"'
bind -x '"\C-p": edit_system_todos'


## ─────────────────────────────────────────────────────────────────────────────
## 8.LITTLE-STUFF

# Load zoxide. This is a handy program to change directories.
eval "$(zoxide init bash)"

# Speed up the input rate of the keyboard
# xset r rate 300 50

eval "$(luarocks path --local)"

export GH_TOKEN="$(pass github/token)" # Github
# export CROC_SECRET="$(pass croc/secret)"

files=("$HOME/Downloads/fallout"/*/*.png)
if [[ -e "${files[0]}" ]]; then
    # Kies een willekeurige index uit de totale lengte van de array
    random_file="${files[RANDOM % ${#files[@]}]}"
    ln -sf "$random_file" "$HOME/.config/kitty/current_fallout.png"
fi


## ─────────────────────────────────────────────────────────────────────────────

[ -r "$HOME/.config/X/x_profile.sh" ] && . "$HOME/.config/X/x_profile.sh"

export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"
[ -r "$INPUTRC" ] && bind -f "$INPUTRC"


# Ontgrendel GPG en start goimapnotify automatisch na opstarten
if command -v goimapnotify >/dev/null 2>&1; then
    if ! systemctl --user is-active --quiet goimapnotify@contact.tropa@gmail.com.service; then
        pass contact.tropa@gmail.com > /dev/null 2>&1 || pass contact.tropa@gmail.com > /dev/null
        systemctl --user import-environment GNUPGHOME PASSWORD_STORE_DIR DISPLAY WAYLAND_DISPLAY XDG_RUNTIME_DIR DBUS_SESSION_BUS_ADDRESS
        systemctl --user restart goimapnotify@contact.tropa@gmail.com.service
    fi
fi

# GPG-agent voorbereiden voor Crostini
export GNUPGHOME="$HOME/.config/gnupg"
gpgconf --launch gpg-agent >/dev/null 2>&1


# source ~/.config/fzf/fzf-tab-completion/bash/fzf-bash-completion.sh
# bind -x '"\t": fzf_bash_completion'

