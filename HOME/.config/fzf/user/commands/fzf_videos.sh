#!/usr/bin/env -S bash

# Doelmap standaard instellen op ~/Videos
target_dir="${1:-$HOME/Videos}"
cd "$target_dir" || exit 1

FZF_DIR="$HOME/.config/fzf"

# Slimme video-preview functie inclusief metadata en thumbnail
smart_preview() {
    local file="$1"

    if [ ! -f "$file" ]; then
        return 0
    fi

    # Controleer of het om een videobestand gaat
    if [[ "$file" =~ \.(mp4|mkv|webm|avi|mov|m4v|flv|wmv|ogm)$ ]]; then
        # Metadata ophalen via ffprobe en jq
        local json title dur_sec
        json=$(ffprobe -v error -print_format json -show_format "$file" 2>/dev/null)
        title=$(echo "$json" | jq -r ".format.tags.title // \"Onbekend\"")
        dur_sec=$(echo "$json" | jq -r ".format.duration // 0" | cut -d. -f1)

        # Fallback naar de bestandsnaam als er geen interne titel-tag is
        if [ "$title" = "Onbekend" ]; then
            title=$(basename "$file")
        fi

        # Print metadata naar de preview (komt boven de afbeelding te staan)
        printf "\n"
        printf "TITLE ‧ ‧: %s\n" "$title"
        printf "DURATION : %02d:%02d\n" "$((dur_sec / 60))" "$((dur_sec % 60))"
        printf "\n"
        printf "%*s\n" "${FZF_PREVIEW_COLUMNS:-40}" "" | tr " " "="
        printf "\n"

        # Video thumbnail genereren en tonen via kitten icat
        ffmpeg -ss 00:00:03 -i "$file" -t 00:00:03 \
            -vf "scale=640:-2:flags=lanczos" \
            -f image2pipe -vcodec png - 2>/dev/null | \
            kitten icat --clear \
            --transfer-mode=memory \
            --stdin=yes \
            --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
            --align center
        return 0
    fi

    # Fallback voor overige bestanden
    echo "Geen video preview beschikbaar voor: $(basename "$file")"
}
export -f smart_preview

# Basis-opties voor fd
BASE_FD_OPTS=(
    --hidden
    --no-ignore
    --strip-cwd-prefix=always
    --full-path
)

# Ondersteunde video-extensies
VIDEO_EXTS=(
    --extension mp4
    --extension mkv
    --extension webm
    --extension avi
    --extension mov
    --extension m4v
    --extension flv
    --extension wmv
    --extension ogm
)

# Hulpfunctie om alleen videobestanden op te halen
list_items() {
    fd --type f --follow "${BASE_FD_OPTS[@]}" "${VIDEO_EXTS[@]}"
}
export -f list_items
export BASE_FD_OPTS VIDEO_EXTS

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
    --prompt="[Video Preview] >>> "
    --info=right
    --color='query:#d0d0d0:italic'

## BORDERS
    --border=bottom
    --color='border:#515151'
    --border-label="[ Inhoud van: $(basename "$target_dir") ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom

    --list-border=rounded
    --list-label="[ VIDEO BESTANDEN ]"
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
# #!/usr/bin/env -S bash
#
# # Doelmap standaard instellen op ~/Videos
# target_dir="${1:-$HOME/Videos}"
# cd "$target_dir" || exit 1
#
# FZF_DIR="$HOME/.config/fzf" # of $HOME/.config/fzf
#
# # Slimme video-fragment preview functie
# smart_preview() {
#     local file="$1"
#
#     if [ ! -f "$file" ]; then
#         return 0
#     fi
#
#     # Controleer of het om een videobestand gaat
#     if [[ "$file" =~ \.(mp4|mkv|webm|avi|mov|m4v|flv|wmv|ogm)$ ]]; then
#         # Forceer output als PNG i.p.v. PPM zodat kitten icat het direct naar RGB kan omzetten
#         ffmpeg -ss 00:00:03 -i "$file" -t 00:00:03 \
#             -vf "scale=640:-2:flags=lanczos" \
#             -f image2pipe -vcodec png - 2>/dev/null | \
#             kitten icat --clear \
#             --transfer-mode=memory \
#             --stdin=yes \
#             --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
#             --align center
#         return 0
#     fi
#
#     # Fallback voor overige bestanden
#     echo "Geen video preview beschikbaar voor: $(basename "$file")"
# }
# export -f smart_preview
#
# # Basis-opties voor fd
# BASE_FD_OPTS=(
#     --hidden
#     --no-ignore
#     --strip-cwd-prefix=always
#     --full-path
# )
#
# # Ondersteunde video-extensies
# VIDEO_EXTS=(
#     --extension mp4
#     --extension mkv
#     --extension webm
#     --extension avi
#     --extension mov
#     --extension m4v
#     --extension flv
#     --extension wmv
#     --extension ogm
# )
#
# # Hulpfunctie om alleen videobestanden op te halen
# list_items() {
#     fd --type f --follow "${BASE_FD_OPTS[@]}" "${VIDEO_EXTS[@]}"
# }
# export -f list_items
# export BASE_FD_OPTS VIDEO_EXTS
#
# FZF_OPTS=(
# ## STANDARD SETTINGS
#     --ignore-case
#     --smart-case
#     --ansi
#     --no-bold
#     --height=100%
#     --cycle
#     --gap=1
#     --scroll-off=1
#     --gap-line="─"
#     --highlight-line
#     --pointer="󰜃 "
#     --marker=" "
#     --no-scrollbar
#     --layout=reverse
#
# ## INPUT
#     --input-border=none
#     --prompt="[Video Preview] >>> "
#     --info=right
#     --color='query:#d0d0d0:italic'
#
# ## BORDERS
#     --border=bottom
#     --color='border:#515151'
#     --border-label="[ Inhoud van: $(basename "$target_dir") ]"
#     --color='label:#D0D0D0'
#     --border-label-pos=6:bottom
#
#     --list-border=rounded
#     --list-label="[ VIDEO BESTANDEN ]"
#     --list-label-pos=6:bottom
#     --color='list-fg:#d0d0d0,list-bg:-1'
#     --color='current-fg:#ff5050:bold,current-bg:-1'
#     --color='gutter:-1'
#
#     --preview-border=rounded
#
# ## PREVIEW WINDOW
#     --preview-window=right:66%
#     --preview="smart_preview {}"
#
# ## BINDINGS
#     --bind="esc:execute(bash \"$FZF_DIR/user/fzf_user.sh\")+abort"
#
# ## BOOLEAN OPTIONS
#     --no-multi
# )
#
# list_items | fzf "${FZF_OPTS[@]}"
