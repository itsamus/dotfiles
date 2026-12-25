## ─────────╮
## .PROFILE │
## ─────────┴──────────────────────────────────────────────────────────────────────────────────────
## Table of Contents

## Enables the same enviorment for the root user
# if [ "$(id -u)" -eq 0 ]; then
#     export HOME="/home/itsamus"
# fi

## 1.XDG-CONFIGURATION

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_CONFIG_DIRS="${XDG_CONFIG_DIRS:-/etc/xdg}"
export XDG_LANGUAGES="$HOME/.languages"

# export XDG_CONFIG_HOME="$HOME/.config"
# export XDG_DATA_HOME="$HOME/.local/share"
# export XDG_STATE_HOME="$HOME/.local/state"
# export XDG_CACHE_HOME="$HOME/.cache"
# export XDG_CONFIG_DIRS="/etc/xdg"
# export XDG_LANGUAGES="$HOME/.languages"

## ────────────────────────────────────────────────────────────────────────────────────────────────
## 2.LANGUAGES

export GOPATH="$HOME/.languages/go"
export DENO_INSTALL="$XDG_LANGUAGES/deno"
export CARGO_HOME="$XDG_LANGUAGES/rust/cargo"
export RUSTUP_HOME="$XDG_LANGUAGES/rust/rustup"


[ -f "$CARGO_HOME/env" ] && . "$CARGO_HOME/env"

# export CARGO_HOME="$HOME/.languages/rust/cargo"
# export RUSTUP_HOME="$HOME/.languages/rust/rustup"
export NPM_GLOBAL_HOME="$XDG_DATA_HOME/npm"
export NPM_CONFIG_CACHE="$XDG_CACHE_HOME/npm"
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME/npm/npmrc"

export GRADLE_USER_HOME="$XDG_LANGUAGES/gradle"

# . "$HOME/.languages/rust/cargo/env"

## ─────────────────────────────────────────────────────────────────────────────
## 3.POSIX-compatibel_PATHS

for dir in \
    "/opt/nvim/bin" \
    "/bin" \
    "/sbin" \
    "/usr/bin" \
    "/usr/sbin" \
    "/usr/local/bin" \
    "/usr/local/sbin" \
    "$HOME/.local/bin" \
    "$CARGO_HOME/bin" \
    "$DENO_INSTALL/bin" \
    "$HOME/.local/share/gem/ruby/3.3.0/bin"
do
    if [ -d "$dir" ]; then
        case ":$PATH:" in
            *":$dir:"*) ;;
            *) PATH="$dir${PATH:+:$PATH}" ;;
        esac
    fi
done
export PATH

## ─────────────────────────────────────────────────────────────────────────────
## 4.REGULAR-ENVIRONMENT

export BROWSER="/bin/garcon-url-handler"
export EDITOR="nvim"
export MANPAGER="nvim +Man!"
export DISPLAY="${DISPLAY:-:0}"
export TZ="Europe/Brussels"

export GNUPGHOME="$XDG_CONFIG_HOME/gnupg"
export PASSWORD_STORE_DIR="$XDG_CONFIG_HOME/password-store"
export FIGLET_FONTDIR="$XDG_CONFIG_HOME/figlet"
export HISTFILE="$XDG_CACHE_HOME/bash_history"
export LESSHISTFILE="-"
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/ripgreprc"
export WGETRC="$XDG_CONFIG_HOME/wget/wgetrc"
export TLDR_CONFIG_DIR="$XDG_CONFIG_HOME/tldr"
export LYNX_CFG="$XDG_CONFIG_HOME/lynx.cfg"
export NOTMUCH_CONFIG="$XDG_CONFIG_HOME/notmuch/config"
export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"
export FFMPEG_DATADIR="$XDG_CONFIG_HOME/ffmpeg"
export BOXES="$XDG_CONFIG_HOME/boxes/boxes"

export XCURSOR_THEME="Bibata-Modern-Ice"
export XCURSOR_SIZE=24


## ────────────────────────────────────────────────────────────────────────────────────────────────
## 5.COLORS

[ -r "$XDG_CONFIG_HOME/dir_colors" ] && eval "$(dircolors -b "$XDG_CONFIG_HOME/dir_colors")"
export EZA_COLORS="reset"

export NEWT_COLORS="
    actbutton=black,brightred
    actcheckbox=black,brightred
    actlistbox=black,brightred
    actmenu=white,white
    actsellistbox=black,brightred
    acttextbox=white,white
    border=brightred,black
    button=black,brightred
    checkbox=brightred,black
    compactbutton=brightred,black
    disabledentry=white,white
    disentry=white,white
    emptyscale=white,white
    entry=brightred,black
    fullscale=white,white
    helpline=white,white
    label=white,white
    listbox=brightred,black
    menu=white,white
    root=brightred,black
    roottext=white,white
    sellistbox=white,white
    shadow=black,black
    textbox=brightred,black
    title=black,brightred
    window=black,black
"

if [ -n "$BASH_VERSION" ] && [ -r "$XDG_CONFIG_HOME/bash/.bashrc" ]; then
    . "$XDG_CONFIG_HOME/bash/.bashrc"
fi














## 3.LIBRARIES

# export LD_LIBRARY_PATH=/usr/local/lib:$LD_LIBRARY_PATH
# export LIBRARY_PATH=/usr/local/lib:$LIBRARY_PATH
# export LD_LIBRARY_PATH="/usr/local/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"


## ────────────────────────────────────────────────────────────────────────────────────────────────
## 4.REGULAR-ENVIRONMENT

# X-files
# [ -r "$HOME/.config/X/x_profile.sh" ] && . "$HOME/.config/X/x_profile.sh"

# export BROWSER="/usr/bin/librewolf"                          # Browser

# export BROWSER="/bin/garcon-url-handler"
# export EDITOR='nvim'                                         # Terminal editor
# export DISPLAY="${DISPLAY:-:0}"
# export GNUPGHOME="$HOME/.config/gnupg"                       # GNUPG
# export MANPAGER='nvim +Man!'                                 # Terminal Manpager
# export PASSWORD_STORE_DIR="$HOME/.config/password-store"     # Passwords
# export TZ='Europe/Brussels'
#
# export DENO_INSTALL="/home/itsamus/.deno"                    # Path for dno (used for yt-dlp)
# export FIGLET_FONTDIR="$XDG_CONFIG_HOME/figlet"              # Directory for figlets.
# export HISTFILE="$XDG_CACHE_HOME/bash_history"               # Shell history file.
# export LESSHISTFILE=-                                        # Less history file.
# export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/ripgreprc" # Path for ripgrep.
# export WGETRC=$HOME/.config/wget/wgetrc                      # Path for the wget file.
# export TLDR_CONFIG_DIR="$XDG_CONFIG_HOME/tldr"
# LYNX_CFG="$XDG_CONFIG_HOME"/lynx.cfg
#
# export NOTMUCH_CONFIG="$HOME/.config/notmuch/config"
#

## ───────────────────────────────────────────────────────────────────────────────────────────────

# eval `dircolors /home/itsamus/.config/dir_colors`
# export EZA_COLORS="reset"

## EZA-Colors
# export BOXES="$XDG_CONFIG_HOME/boxes/boxes"
# export EZA_COLORS="di=3;38;5;21:ex=38;5;46:fi=38;5;250:ln=3;38;5;165:or=1;38;5;16;48;5;197:ur=38;5;240:uw=38;5;250:ux=38;5;196:ue=38;5;196:gr=38;5;240:gw=38;5;250:gx=38;5;196:tr=38;5;240:tw=38;5;250:tx=38;5;196:lp=38;5;201:*.py=38;2;255;188;45:*.lua=38;2;81;175;239:*.js=38;2;247;223;30:*.ts=38;2;49;120;198:*.rs=38;2;222;165;132:*.go=38;2;0;173;216:*.c=38;2;168;185;204:*.cpp=38;2;168;185;204:*.cc=38;2;168;185;204:*.cxx=38;2;168;185;204:*.java=38;2;237;139;0:*.php=38;2;119;123;180:*.rb=38;2;204;52;45:*.swift=38;2;240;81;56:*.kt=38;2;127;82;255:*.kts=38;2;127;82;255:*.dart=38;2;1;117;194:*.ex=38;2;78;42;142:*.exs=38;2;78;42;142:*.hs=38;2;94;80;134:*.html=38;2;227;79;38:*.htm=38;2;227;79;38:*.css=38;2;21;114;182:*.scss=38;2;204;102;153:*.sass=38;2;204;102;153:*.jsx=38;2;97;218;251:*.tsx=38;2;49;120;198:*.vue=38;2;79;192;141:*.svelte=38;2;255;62;0:*.astro=38;2;255;93;1:*.json=38;2;251;192;45:*.yaml=38;2;203;23;30:*.yml=38;2;203;23;30:*.toml=38;2;156;156;156:*.xml=38;2;227;121;51:*.md=38;2;0;131;209:*.txt=38;2;176;190;197:*.sql=38;2;68;121;161:*.sh=38;2;78;154;6:*.bash=38;2;78;154;6:*.nvim=38;2;80;160;64:*rc=38;2;149;91;227"
# export EZA_COLORS="di=2;38;5;34"

# export NEWT_COLORS="
#     actbutton=black,brightred
#     actcheckbox=black,brightred
#     actlistbox=black,brightred
#     actmenu=white,white
#     actsellistbox=black,brightred
#     acttextbox=white,white
#     border=brightred,black
#     button=black,brightred
#     checkbox=brightred,black
#     compactbutton=brightred,black
#     disabledentry=white,white
#     disentry=white,white
#     emptyscale=white,white
#     entry=brightred,black
#     fullscale=white,white
#     helpline=white,white
#     label=white,white
#     listbox=brightred,black
#     menu=white,white
#     root=brightred,black
#     roottext=white,white
#     sellistbox=white,white
#     shadow=black,black
#     textbox=brightred,black
#     title=black,brightred
#     window=black,black
# "

## ────────────────────────────────────────────────────────────────────────────────────────────────
## Paths
# PATHS_TO_ADD=(
#   "/bin"
#   "/usr/bin"
#   "/usr/local/bin"
#   "$HOME/.local/bin"
#   "$CARGO_HOME/bin"
#   "$HOME/EX-programs/lib"
# )
# NEW_PATH=""
# for dir in "${PATHS_TO_ADD[@]}"; do
#   [[ -d "$dir" ]] && NEW_PATH="${NEW_PATH:+$NEW_PATH:}$dir"
# done
# export PATH="$NEW_PATH:$PATH"

# PATHS_TO_ADD=(
#     "/bin"
#     "/usr/bin"
#     "/usr/local/bin"
#     "$HOME/.local/bin"
#     "$CARGO_HOME/bin"
#     "$HOME/.local/share/gem/ruby/3.3.0/bin"
#     "/opt/nvim/bin"
# )
#
# NEW_PATH=""
# for dir in "${PATHS_TO_ADD[@]}"; do
#     [[ -d "$dir" ]] && NEW_PATH="${NEW_PATH:+$NEW_PATH:}$dir"
# done
#
# # Gebruik alleen de opgebouwde lijst (eventueel met de rest van het oude pad erachter als je dat per se wilt)
# export PATH="$NEW_PATH"


## ────────────────────────────────────────────────────────────────────────────────────────────────
## Little-Stuff
# . "/home/itsamus/.config/bash/.bashrc"
# . "$HOME/.languages/rust/cargo/env"


## ────────────────────────────────────────────────────────────────────────────────────────────────
# export ABOOK_DIR="$HOME/.config/abook"
# export ABOOKRC="$HOME/.config/abookrc"
# export VAULT_DIR="$HOME/wiki"
# export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"
# export SIMPLELOGIN_API_KEY=""


# export XCURSOR_THEME="Itsamus"
# export XCURSOR_SIZE=24
# export FFMPEG_DATADIR="$XDG_CONFIG_HOME"/ffmpeg
