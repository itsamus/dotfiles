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
            Files)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/file_icon.png\"
                ;;
            Executables)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/executable_icon.png\"
                ;;
            Directories)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/directory_icon.png\"
                ;;
            Manpages)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/manpage_icon.png\"
                ;;
            User)
                kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/user_icon.png\"
                ;;
                *)
                echo \"Geen preview voor {}\"
                ;;
        esac
        "

## BINDINGS
--bind="ctrl-f:execute($FZF_DIR/file/fzf_file.sh)+abort"
--bind="ctrl-d:execute($FZF_DIR/directory/fzf_directory.sh)+abort"
--bind="esc:execute($FZF_DIR/start-list.sh)+abort"

## BOOLEAN OPTIONS
    ## --multi
    --no-multi

    ## --tac
)


CHOICE=$(printf "Applications\nDesktop\nDocuments\nDownloads\nMusic\nPictures\nPublic\nTemplates\nVideos" | fzf "${FZF_OPTS[@]}")
case "$CHOICE" in
    Applications)
        $FZF_DIR/user/commands/fzf_applications.sh
        ;;
    Desktop)
        $FZF_DIR/user/commands/fzf_desktop.sh
        ;;
    Documents)
        $FZF_DIR/user/commands/fzf_documents.sh
        ;;
    Downloads)
        $FZF_DIR/user/commands/fzf_downloads.sh
        ;;
    Music)
        $FZF_DIR/user/commands/fzf_music.sh
        ;;
    Pictures)
        $FZF_DIR/user/commands/fzf_pictures.sh
        ;;
    Public)
        $FZF_DIR/user/commands/fzf_public.sh
        ;;
    Templates)
        $FZF_DIR/user/commands/fzf_templates.sh
        ;;
    Videos)
        $FZF_DIR/user/commands/fzf_videos.sh
        ;;
    *)
        ;;
esac

