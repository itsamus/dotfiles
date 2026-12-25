#!/usr/bin/env -S bash

## This is a startup script for fzf to select an option.

FZF_DIR="$HOME/.config/fzf"
IMAGE_DIR="$FZF_DIR/preview-images"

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
    # --info=right
    # --info-command='echo -e "\x1b[33;1m$FZF_POS\x1b[m/$FZF_INFO"'
    --info=hidden

    --color='query:#d0d0d0:bold'

## BORDERS
 ## Full Border
    --border=bottom
    --color='border:#515151'

    --border-label="[ \C: [Files] ── [E]xecutables ── [D]irectories ── [U]ser ── [W]iki ── [M]anpages ]"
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
    --color='hl:#ff5050:italic'

--color='gutter:-1'

 ## Preview Border
    --preview-border=rounded
    ## --preview-label=""
    ## --color=''

## PREVIEW WINDOW
    --preview-window=right:33%
    --preview="
    case {} in
            Mail)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/mail_icon.png\"
                ;;
            Music)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/music_icon.png\"
                ;;
            Manpages)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/manpage_icon.png\"
                ;;
                *)
                ;;
        esac
        "

## BINDINGS
--bind="ctrl-f:execute($FZF_DIR/file/fzf_file.sh)"
--bind="ctrl-s:execute($FZF_DIR/executable/fzf_executable.sh)"
--bind="ctrl-d:execute($FZF_DIR/directory/fzf_directory.sh)"
--bind="ctrl-w:execute($FZF_DIR/wiki/fzf_wiki.sh)"
--bind="esc:abort"
--bind="ctrl-c:ignore"

## BOOLEAN OPTIONS
    ## --multi
    --no-multi

    ## --tac
)


CHOICE=$(printf "Mail\nMusic\nManpages" | fzf "${FZF_OPTS[@]}")
case "$CHOICE" in
    Mail)
        $FZF_DIR/mail/fzf_mail.sh
        ;;
    Music)
        $FZF_DIR/music/fzf_music.sh
        ;;
    Manpages)
        $FZF_DIR/manpage/fzf_manpage.sh
        ;;
    *)
        ;;
esac
