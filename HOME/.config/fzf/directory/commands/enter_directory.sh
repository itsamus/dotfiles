#!/usr/bin/env -S bash

target_dir="$1"

# Als er geen geldig pad is meegegeven, stop dan
if [ -z "$target_dir" ] || [ ! -d "$target_dir" ]; then
    exit 0
fi

FZF_DIR="$HOME/.config/fzf"

# Slimme Preview: eza voor mappen, batcat voor bestanden
smart_preview() {
    if [ -d "$1" ]; then
        eza \
            -Alh \
            --tree \
            -L 2 \
            --no-user \
            --no-time \
            --color=always \
            --icons=always \
            --follow-symlinks \
            --group-directories-last \
            "$1"
    else
        batcat --theme='1337' --color=always --decorations=never "$1"
    fi
}
export -f smart_preview

FD_OPTS=(
    --hidden
    --ignore-case
    --follow
    --strip-cwd-prefix=always
    --full-path
    --max-depth 1
    --type d
    --type f
    --type l
    --ignore-file "$FZF_DIR/directory/commands/fd_ignore"
)

# We gebruiken een while-loop zodat je oneindig diep kunt mappen induiken
# en bestanden direct kunt openen zonder dat fzf crasht.
while true; do
    if [ ! -d "$target_dir" ]; then
        break
    fi

    # Dynamische FZF opties zodat de titel netjes verandert per map
    FZF_OPTS=(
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
        --input-border=none
        --prompt="[Inhoud] >>> "
        --info=right
        --color='query:#d0d0d0:italic'
        --border=bottom
        --color='border:#515151'
        --border-label="[ Inhoud van: $(basename "$target_dir") ]"
        --color='label:#D0D0D0'
        --border-label-pos=6:bottom
        --list-border=rounded
        --list-label="[ BESTANDEN & MAPPEN ]"
        --list-label-pos=6:bottom
        --color='list-fg:#d0d0d0,list-bg:-1'
        --color='current-fg:#ff5050:bold,current-bg:-1'
        --color='gutter:-1'
        --preview-border=rounded
        --preview-window=right:66%
        --preview="smart_preview {}"
        --bind="alt-m:execute(bash \"$FZF_DIR/directory/commands/move_directory.sh\" {})+reload(fd \"\${FD_OPTS[@]}\")"
        --bind="alt-n:execute(bash \"$FZF_DIR/directory/commands/create_directory.sh\" {})+reload(fd \"\${FD_OPTS[@]}\")"
        --bind="alt-d:execute(bash \"$FZF_DIR/directory/commands/remove_directory.sh\" {})+reload(fd \"\${FD_OPTS[@]}\")"
        --bind="esc:abort"
        --no-multi
    )

    # Start fzf in de huidige target_dir en vang zowel de output als de exit-code op
    selected=$(cd "$target_dir" && fd "${FD_OPTS[@]}" | fzf "${FZF_OPTS[@]}")
    exit_code=$?

    # Als de exit-code 130 is (Escape ingedrukt)
    if [ $exit_code -eq 130 ]; then
        # Als we al in $HOME (of de root /) zijn, ga dan terug naar start-list.sh i.p.v. afsluiten
        if [ "$target_dir" = "$HOME" ] || [ "$target_dir" = "/" ]; then
            exec bash "$FZF_DIR/start-list.sh"
        fi

        parent_dir="$(dirname "$target_dir")"
        
        # Als we niet verder omhoog kunnen, ga ook naar start-list.sh
        if [ "$target_dir" = "$parent_dir" ]; then
            exec bash "$FZF_DIR/start-list.sh"
        fi

        target_dir="$parent_dir"
        continue
    fi

    # Als je op ESC drukt (geen selectie) of lege output krijgt, sluit het script netjes af
    [ -z "$selected" ] && exit 0

    # Maak het pad absoluut als dat nodig is
    if [[ "$selected" != /* ]]; then
        selected="$target_dir/$selected"
    fi

    # Actie op basis van wat je hebt geselecteerd
    if [ -f "$selected" ]; then
        # Bestand geselecteerd -> open in nvim
        nvim "$selected"
    elif [ -d "$selected" ]; then
        # Map geselecteerd -> update de target_dir en start fzf opnieuw in die map
        target_dir="$selected"
    fi
done
