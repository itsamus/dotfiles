#!/usr/bin/env -S bash

# Gebruik het opgegeven pad, of val standaard terug op ~/
target_dir="${1:-$HOME}"
cd "$target_dir" || exit 1

FZF_DIR="$HOME/.config/fzf"

# Smart preview voor PDF's (met kitten icat en --fit contain tegen overflow)
smart_preview() {
    local file="$1"

    # Als het een PDF is, render de eerste pagina als thumbnail
    if [[ "$file" =~ \.pdf$ ]]; then
        pdftoppm -png \
            -f 1 \
            -l 1 \
            -singlefile "$file" 2>/dev/null | \
            kitten icat --clear \
            --transfer-mode=memory \
            --stdin=yes \
            --place="${FZF_PREVIEW_COLUMNS}x${FZF_PREVIEW_LINES}@0x0" \
            --align center
        return 0
    fi

    # Fallback
    echo "Geen preview beschikbaar voor: $(basename "$file")"
}
export -f smart_preview

# Basis-opties voor fd
BASE_FD_OPTS=(
    --hidden
    --strip-cwd-prefix=always
    --full-path
)

# Alleen PDF-extensies toestaan voor bestanden
PDF_EXTS=(
    --extension pdf
)

# Hulpfunctie om ALLEEN PDF-bestanden op te halen (geen mappen meer)
list_items() {
    fd --type f --follow "${BASE_FD_OPTS[@]}" "${PDF_EXTS[@]}"
}
export -f list_items
export BASE_FD_OPTS PDF_EXTS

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
    --prompt="[PDF Viewer] >>> "
    --info=right
    --color='query:#d0d0d0:italic'

## BORDERS
    --border=bottom
    --color='border:#515151'
    --border-label="[ Inhoud van: $(basename "$target_dir") ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom

    --list-border=rounded
    --list-label="[ PDF BESTANDSWEERGAVE ]"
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
