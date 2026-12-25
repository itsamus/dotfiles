#!/usr/bin/env -S bash

# Doelmap standaard instellen op ~/Templates
target_dir="${1:-$HOME/Templates}"
cd "$target_dir" || exit 1

FZF_DIR="$HOME/.config/fzf"

# Slimme preview voor templates (tekst/code en evt. afbeeldingen)
smart_preview() {
    local file="$1"

    if [ ! -f "$file" ]; then
        return 0
    fi


    # 2. Voor tekstbestanden en code-templates met batcat
    if command -v batcat &>/dev/null; then
        batcat --theme="1337" \
            --color=always \
            --decorations never "$file"
        kitten icat --clear > /dev/tty 2>&1
        return 0
    else
        head -n 100 "$file"
        return 0
    fi
}
export -f smart_preview

# Basis-opties voor fd
BASE_FD_OPTS=(
    --hidden
    --no-ignore
    --strip-cwd-prefix=always
    --full-path
)

# Hulpfunctie om alle bestanden in ~/Templates op te halen
list_items() {
    fd --type f --follow "${BASE_FD_OPTS[@]}"
}
export -f list_items
export BASE_FD_OPTS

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
    --prompt="[Templates] >>> "
    --info=right
    --color='query:#d0d0d0:italic'

## BORDERS
    --border=bottom
    --color='border:#515151'
    --border-label="[ Inhoud van: $(basename "$target_dir") ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom

    --list-border=rounded
    --list-label="[ TEMPLATES ]"
    --list-label-pos=6:bottom
    --color='list-fg:#d0d0d0,list-bg:-1'
    --color='current-fg:#ff5050:bold,current-bg:-1'
    --color='gutter:-1'

    --preview-border=rounded

## PREVIEW WINDOW
    --preview-window=right:66%
    --preview="smart_preview {}"

## BINDINGS
    --bind="esc:execute(bash \"$FZF_DIR/user/fzf_user.sh\")+abort"

## BOOLEAN OPTIONS
    --no-multi
)

list_items | fzf "${FZF_OPTS[@]}"
