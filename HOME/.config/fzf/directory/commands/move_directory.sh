#!/usr/bin/env bash

# De geselecteerde map komt binnen via het eerste argument ($1)
src="$1"

if [ -z "$src" ] || [ ! -e "$src" ]; then
    exit 0
fi

dir_name=$(basename "$src")
FZF_DIR="$HOME/.config/fzf"

# Preview functie voor de doelmap in fzf
eza_preview2() {
    LC_COLLATE=C \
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
}
export -f eza_preview2

FD_OPTS=(
    --hidden
    --ignore-case
    --follow
    --strip-cwd-prefix=always
    --full-path
    --absolute-path
    --type d
    --type l
    --ignore-file "$FZF_DIR/directory/fd_ignore"
)

# Open fzf om visueel de doelmap te selecteren
dest=$(cd "$HOME" && fd "${FD_OPTS[@]}" | fzf \
    --prompt="Verplaats '$dir_name' naar ➔ " \
    --height=100% \
    --layout=reverse \
    --border=bottom \
    --preview-window=right:66% \
    --preview="eza_preview2 {}")

# Als er een bestemming is gekozen
if [ -n "$dest" ]; then
    # Extra beveiliging: zorg dat je een map niet per ongeluk in zichzelf verplaatst
    if [[ "$dest" == "$src"* ]]; then
        echo "Fout: Kan een map niet in zichzelf verplaatsen!"
        sleep 2
        exit 1
    fi
    
    # Voer de verhuizing uit naar de gekozen doelmap
    mv "$src" "$dest/"
fi
