#!/usr/bin/env -S bash

# Doelmap standaard instellen op ~/Pictures
target_dir="${1:-$HOME/Pictures}"
cd "$target_dir" || exit 1

FZF_DIR="$HOME/.config/fzf"

# Slimme preview voor afbeeldingen en media in Pictures
smart_preview() {
    local file="$1"

    if [ ! -f "$file" ]; then
        return 0
    fi

    # 1. Voor afbeeldingsformaten: direct tonen met kitten icat
    if [[ "$file" =~ \.(avif|jpg|jpeg|jxl|mjpg|mjpeg|gif|bmp|pbm|pgm|ppm|tga|xbm|xpm|tif|tiff|png|svg|svgz|mng|pcx|xcf|xwd|cgm|emf|webp)$ ]]; then
        kitten icat --clear \
            --transfer-mode=memory \
            --stdin=no \
            --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
            --scale-up \
            --align center "$file"
        return 0
    fi

    # 2. Voor video-formaten (uit je lijst): eerste frame extraheren en tonen als thumbnail
    if [[ "$file" =~ \.(mov|mpg|mpeg|m2v|mkv|webm|ogm|mp4|m4v|mp4v|vob|qt|nuv|wmv|asf|rm|rmvb|flc|avi|fli|flv|gl|dl|yuv)$ ]]; then
        ffmpeg -ss 00:00:01 -i "$file" -vframes 1 -f image2 - 2>/dev/null | \
            kitten icat --clear \
            --transfer-mode=memory \
            --stdin=yes \
            --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
            --fit contain \
            --align center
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

# Alle opgegeven afbeeldings- en mediabestandsextensies
MEDIA_EXTS=(
    --extension avif
    --extension jpg
    --extension jpeg
    --extension jxl
    --extension mjpg
    --extension mjpeg
    --extension gif
    --extension bmp
    --extension pbm
    --extension pgm
    --extension ppm
    --extension tga
    --extension xbm
    --extension xpm
    --extension tif
    --extension tiff
    --extension png
    --extension svg
    --extension svgz
    --extension mng
    --extension pcx
    --extension mov
    --extension mpg
    --extension mpeg
    --extension m2v
    --extension mkv
    --extension webm
    --extension webp
    --extension ogm
    --extension mp4
    --extension m4v
    --extension mp4v
    --extension vob
    --extension qt
    --extension nuv
    --extension wmv
    --extension asf
    --extension rm
    --extension rmvb
    --extension flc
    --extension avi
    --extension fli
    --extension flv
    --extension gl
    --extension dl
    --extension xcf
    --extension xwd
    --extension yuv
    --extension cgm
    --extension emf
)

# Hulpfunctie om alleen bestanden op te halen die voldoen aan de lijst (geen mappen)
list_items() {
    fd --type f --follow "${BASE_FD_OPTS[@]}" "${MEDIA_EXTS[@]}"
}
export -f list_items
export BASE_FD_OPTS MEDIA_EXTS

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
    --prompt="[Pictures] >>> "
    --info=right
    --color='query:#d0d0d0:italic'

## BORDERS
    --border=bottom
    --color='border:#515151'
    --border-label="[ Inhoud van: $(basename "$target_dir") ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom

    --list-border=rounded
    --list-label="[ PICTURES & MEDIA ]"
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
