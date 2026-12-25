#!/usr/bin/env -S bash

FZF_DIR="$HOME/.config/fzf"

# Preview functie voor manpages: haalt de manpage op en stript de ANSI-codes voor batcat of col
man_preview() {
    local cmd="$1"
    if [ -n "$cmd" ]; then
        # Manpage formatteren en netjes weergeven met batcat (of cat/col als fallback)
        man "$cmd" 2>/dev/null | col -bx | batcat --theme='1337' --color=always --language=man --decorations=never 2>/dev/null || man "$cmd" 2>/dev/null | col -bx
    else
          echo "Geen manpage geselecteerd"
    fi
}
export -f man_preview

# Functie om de gekozen manpage te openen wanneer je op Enter drukt
handle_enter() {
    local selected="$1"
    if [ -n "$selected" ]; then
        # Open de manpage op volledig scherm in de terminal
        man "$selected"
    fi
}
export -f handle_enter

FD_OPTS=(
    # Geen fd nodig voor manpages, we gebruiken het ingebouwde 'apropos' of 'manpath' om commando's op te halen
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
    --prompt="[Manpages] >>> "
    --info=right
    --color='query:#d0d0d0:italic'

## BORDERS
 ## Full Border
    --border=bottom
    --color='border:#515151'
    --border-label="[ Manpages Zoeken ]"
    --color='label:#D0D0D0'
    --border-label-pos=6:bottom

 ## List Border
    --list-border=rounded
    --list-label="[ COMMANDO'S ]"
    --list-label-pos=6:bottom
    --color='list-fg:#d0d0d0,list-bg:-1'
    --color='current-fg:#ff5050:bold,current-bg:-1'
    --color='gutter:-1'

 ## Preview Border
    --preview-border=rounded

## PREVIEW WINDOW
    --preview-window=right:66%
    --preview="man_preview {}"

## BINDINGS
    --bind="enter:execute(handle_enter {})+accept"
    --bind="esc:abort"

## BOOLEAN OPTIONS
    --no-multi
)

while true; do
    selected=$(apropos -s "" . 2>/dev/null | awk '{print $1}' | sed 's/(.*)//' | sort -u | fzf "${FZF_OPTS[@]}")
    exit_code=$?

    if [ $exit_code -eq 130 ] || [ -z "$selected" ]; then
        exec bash "$FZF_DIR/start-list.sh"
    fi

    man "$selected"
done
# while true; do
#     # Haal alle beschikbare manpages op je systeem op (uniek en gesorteerd)
#     # 'apropos -s "" .' of 'man -k .' pakt alle manpages snel op
#     selected=$(apropos -s "" . 2>/dev/null | awk '{print $1}' | sed 's/(.*)//' | sort -u | fzf "${FZF_OPTS[@]}")
#     exit_code=$?
#
#     # Als je op Escape (130) drukt, ga terug naar start-list.sh
#     if [ $exit_code -eq 130 ] || [ -z "$selected" ]; then
#         exec bash "$FZF_DIR/start-list.sh"
#     fi
#
#     # Open de manpage als er iets is geselecteerd
#     if [ -n "$selected" ]; then
#         man "$selected"
#     fi
# done
