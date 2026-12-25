#!/usr/bin/env -S bash

## This script is for the "$Files" option of fzf.

FZF_DIR="$HOME/.config/fzf"


FD_OPTS=(
    --hidden
    --ignore-case
    --follow
    --strip-cwd-prefix=always
    --full-path
    --type d
    --type l
    --ignore-file "$FZF_DIR/file/commands/fd_ignore"
)

FZF_OPTS=(
## STANDARD SETTINGS
    --ignore-case
    --smart-case
    --ansi
    --no-bold
    --height=100%
    --cycle
    --gap=1
    --scroll-off=1
    --gap-line="─"
    --highlight-line
    --pointer="󰜃 "
    --marker=" "
    --no-scrollbar
    --layout=reverse

## INPUT
    --input-border=none
    --prompt=">>> "
    --info=right
    ## --info-command='echo -e "\x1b[33;1m$FZF_POS\x1b[m/$FZF_INFO"'

    --color='query:#d0d0d0:italic'

## BORDERS
 ## Full Border
    --border=bottom
    --color='border:#515151'

    --border-label="[ \M: [F]iles ── [E]xacutables ── [D]irectories ── [M]anpages ── [U]ser ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom
 ## List Border
    --list-border=rounded
    --list-label="[START]"
    ## --color=''
    --list-label-pos=6:bottom

    --color='list-fg:#d0d0d0,list-bg:-1'
    --color='current-fg:#ff5050:bold,current-bg:-1'
    ## --color='current-hl:#fdb082:italic'

--color='gutter:-1'

 ## Preview Border
    --preview-border=rounded
    ## --preview-label=""
    ## --color=''

## PREVIEW WINDOW
    --preview-window=right:66%
    --preview="eza -Alh"
    # --preview="batcat --theme='1337' --color=always --decorations never {}"

## BINDINGS

## BOOLEAN OPTIONS
    --multi
    # --no-multi

    ## --tac
)

cd $HOME
fd "${FD_OPTS[@]}" | fzf "${FZF_OPTS[@]}"
