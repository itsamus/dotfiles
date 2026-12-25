#!/usr/bin/env -S bash

# Gebruik het opgegeven pad, of val standaard terug op ~/Music
target_dir="${1:-$HOME/Music}"
cd "$target_dir" || exit 1

FZF_DIR="$HOME/.config/fzf"

smart_preview() {
    local file="$1"

    # Als het een map is, toon de inhoud in plaats van metadata/audio art
    if [ -d "$file" ]; then
        ls -la "$file"
        return 0
    fi

    # Metadata ophalen via ffprobe en jq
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

    # Album art streamen naar kitten icat met --fit contain om overflow te voorkomen
    ffmpeg -i "$file" \
        -map disp:attached_pic \
        -c:v copy \
        -f image2 - 2>/dev/null | \
        kitten icat --clear \
        --transfer-mode=memory \
        --stdin=yes \
        --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
        --align center
}
export -f smart_preview

# smart_preview() {
#     local file="$1"
#
#     # Als het een map is, toon de inhoud in plaats van metadata/audio art
#     if [ -d "$file" ]; then
#         ls -la "$file"
#         return 0
#     fi
#
#     # Metadata ophalen via ffprobe en jq
#     local json title artist dur_sec
#     json=$(ffprobe -v error -print_format json -show_format "$file" 2>/dev/null)
#     title=$(echo "$json" | jq -r ".format.tags.title // \"Onbekend\"")
#     artist=$(echo "$json" | jq -r ".format.tags.artist // \"Onbekend\"")
#     dur_sec=$(echo "$json" | jq -r ".format.duration // 0" | cut -d. -f1)
#
#     printf "\n"
#     printf "TITLE ‧ ‧: %s\n" "$title"
#     printf "ARTIST ‧ : %s\n" "$artist"
#     printf "DURATION : %02d:%02d\n" "$((dur_sec / 60))" "$((dur_sec % 60))"
#     printf "\n"
#     printf "%*s\n" "${FZF_PREVIEW_COLUMNS:-40}" "" | tr " " "="
#     printf "\n"
#
#     # Album art direct streamen naar kitten icat zonder tijdelijke bestanden
#     ffmpeg -i "$file" \
#         -map disp:attached_pic \
#         -c:v copy \
#         -f image2 - 2>/dev/null | \
#         kitten icat --clear \
#         --transfer-mode=memory \
#         --stdin=yes \
#         --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
#         --scale-up \
#         --align center
# }
# export -f smart_preview

# Basis-opties voor fd (we halen --follow hier weg en zetten hem direct bij de zoekopdrachten)
BASE_FD_OPTS=(
    --hidden
    --strip-cwd-prefix=always
    --full-path
)

# Extensies voor audiobestanden
AUDIO_EXTS=(
    --extension aac
    --extension au
    --extension flac
    --extension m4a
    --extension mid
    --extension midi
    --extension mka
    --extension mp3
    --extension mpc
    --extension ogg
    --extension ra
    --extension wav
)

# Hulpfunctie om zowel mappen als audiobestanden (inclusief symlinks) op te halen
list_items() {
    fd --type d --follow "${BASE_FD_OPTS[@]}"
    fd --type f --follow "${BASE_FD_OPTS[@]}" "${AUDIO_EXTS[@]}"
}
export -f list_items
export BASE_FD_OPTS AUDIO_EXTS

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
    --prompt="[Audio] >>> "
    --info=right
    --color='query:#d0d0d0:italic'

## BORDERS
    --border=bottom
    --color='border:#515151'
    --border-label="[ Inhoud van: $(basename "$target_dir") ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom

    --list-border=rounded
    --list-label="[ AUDIO & MAPPEN ]"
    --list-label-pos=6:bottom
    --color='list-fg:#d0d0d0,list-bg:-1'
    --color='current-fg:#ff5050:bold,current-bg:-1'
    --color='gutter:-1'

    --preview-border=rounded

## PREVIEW WINDOW
    --preview-window=right:66%
    --preview="smart_preview {}"

## BINDINGS

    ## \\ TODO: rmpc play add clear toevoegen
    ## \\ TODO: rmpc openen
    --bind="alt-m:execute(bash \"$FZF_DIR/directory/commands/move_directory.sh\" {})+reload(bash -c list_items)"
    --bind="alt-n:execute(bash \"$FZF_DIR/directory/commands/create_directory.sh\" {})+reload(bash -c list_items)"
    --bind="alt-d:execute(bash \"$FZF_DIR/directory/commands/remove_directory.sh\" {})+reload(bash -c list_items)"
    --bind="esc:execute(bash \"$FZF_DIR/user/fzf_user.sh\")+abort"

## BOOLEAN OPTIONS
    --no-multi
)

list_items | fzf "${FZF_OPTS[@]}"
