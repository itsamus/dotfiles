#!/usr/bin/env -S bash

# Doelmap standaard instellen op ~/Downloads
target_dir="${1:-$HOME/Downloads}"
cd "$target_dir" || exit 1

FZF_DIR="$HOME/.config/fzf"

# Slimme gecombineerde preview-functie
smart_preview() {
    local file="$1"

    if [ ! -f "$file" ]; then
        return 0
    fi

    # 1. Voor bestanden met een afbeelding (png, jpg, jpeg, webp, gif)
    if [[ "$file" =~ \.(png|jpg|jpeg|webp|gif)$ ]]; then
        kitten icat --clear \
            --transfer-mode=memory \
            --stdin=no \
            --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
            --scale-up \
            --align center "$file"
        return 0
    fi

    # 2. Voor PDF bestanden
    if [[ "$file" =~ \.pdf$ ]]; then
        pdftoppm -png \
            -f 1 \
            -l 1 \
            -singlefile "$file" 2>/dev/null | \
            kitten icat --clear \
            --transfer-mode=memory \
            --stdin=yes \
            --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
            --fit contain \
            --align center
        return 0
    fi

    # 3. Voor audio bestanden
    if [[ "$file" =~ \.(aac|au|flac|m4a|mid|midi|mka|mp3|mpc|ogg|ra|wav)$ ]]; then
        local json title artist dur_sec
        json=$(ffprobe -v error -print_format json -show_format "$file" 2>/dev/null)
        title=$(echo "$json" | jq -r ".format.tags.title // \"Onbekend\"")
        artist=$(echo "$json" | jq -r ".format.tags.artist // \"Onbekend\"")
        dur_sec=$(echo "$json" | jq -r ".format.duration // 0" | cut -d. -f1)

        printf "\n"
        printf "TITLE ‧ ‧: %s\n" "$title"
        printf "ARTIST ‧ : %s\n" "$artist"
        printf "DURATION : %02d:%02d\n" "$((dur_sec / 60))" "$((dur_sec % 60))"
        printf "\n"
        printf "%*s\n" "${FZF_PREVIEW_COLUMNS:-40}" "" | tr " " "="
        printf "\n"

        ffmpeg -i "$file" \
            -map disp:attached_pic \
            -c:v copy \
            -f image2 - 2>/dev/null | \
            kitten icat --clear \
            --transfer-mode=memory \
            --stdin=yes \
            --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
            --align center
        return 0
    fi

    # 4. Voor tekstbestanden (met batcat en icat clear voor tty)
    if command -v batcat &>/dev/null; then
        batcat --theme="1337" \
            --color=always \
            --decorations never "$file"
        kitten icat --clear > /dev/tty 2>&1
        return 0
    fi

    # Fallback voor overige bestanden
    echo "Geen preview beschikbaar voor: $(basename "$file")"
}
export -f smart_preview

# Basis-opties voor fd
BASE_FD_OPTS=(
    --hidden
    --strip-cwd-prefix=always
    --full-path
)

# Hulpfunctie om ALLE bestanden in Downloads op te halen (geen mappen)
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
    --prompt="[Downloads] >>> "
    --info=right
    --color='query:#d0d0d0:italic'

## BORDERS
    --border=bottom
    --color='border:#515151'
    --border-label="[ Inhoud van: $(basename "$target_dir") ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom

    --list-border=rounded
    --list-label="[ DOWNLOADS BESTANDEN ]"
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
