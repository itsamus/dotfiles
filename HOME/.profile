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
export TZ="Europe/Amsterdam"

export GNUPGHOME="$XDG_CONFIG_HOME/gnupg"
export PASSWORD_STORE_DIR="$XDG_CONFIG_HOME/password-store"

export FIGLET_FONTDIR="$XDG_CONFIG_HOME/figlet"
export HISTFILE="$XDG_CACHE_HOME/bash_history"
export LESSHISTFILE="-"
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME/ripgrep/ripgreprc"
export WGETRC="$XDG_CONFIG_HOME/wget/wgetrc"
export CURL_HOME="$XDG_CONFIG_HOME/curl"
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

## ─────────────────────────────────────────────────────────────────────────────

if [ -n "$BASH_VERSION" ] && [ -r "$XDG_CONFIG_HOME/bash/.bashrc" ]; then
    . "$XDG_CONFIG_HOME/bash/.bashrc"
fi

