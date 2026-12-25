#!/usr/bin/env bash

# De map waar je cursor op staat komt binnen via het eerste argument ($1)
parent_dir="$1"

if [ -z "$parent_dir" ] || [ ! -d "$parent_dir" ]; then
    exit 0
fi

# Maak een tijdelijk bestand aan voor de scratchpad
tmpfile=$(mktemp)

# Schrijf de template met duidelijke instructies
cat << EOF > "$tmpfile"
# ==============================================================================
# SCRATCHPAD: Typ hieronder de naam van de nieuwe directory.
# Sla het bestand op en sluit nvim om de directory aan te maken.
# ==============================================================================
# Doelmap: $parent_dir
# ------------------------------------------------------------------------------

EOF

# Open nvim
${EDITOR:-nvim} "$tmpfile"

# Als het tijdelijke bestand nog bestaat na het sluiten van nvim
if [ -f "$tmpfile" ]; then
    # Filter commentaarlijnen en lege regels weg en haal eventuele witruimte weg
    dir_name=$(grep -v '^#' "$tmpfile" | grep -v '^[[:space:]]*$' | head -n 1 | xargs)

    # Als er een geldige naam is ingevuld, maak de map aan
    if [ -n "$dir_name" ]; then
        mkdir -p "$parent_dir/$dir_name"
    fi

    # Ruim het tijdelijke bestand op
    rm -f "$tmpfile"
fi
# #!/usr/bin/env bash
#
# # De map waar je cursor nu op staat komt binnen via het eerste argument ($1)
# parent_dir="$1"
#
# if [ -z "$parent_dir" ] || [ ! -d "$parent_dir" ]; then
#     exit 0
# fi
#
# # Vraag om de naam van de nieuwe directory
# read -e -p "Nieuwe directory in '$(basename "$parent_dir")': " new_name
#
# if [ -n "$new_name" ]; then
#     # Maak de map direct aan op de plek van je cursor
#     mkdir -p "$parent_dir/$new_name"
# fi
#
# # #!/usr/bin/env bash
# #
# # FZF_DIR="$HOME/.config/fzf"
# #
# # # Preview functie voor de mappen in fzf
# # eza_preview2() {
# #     LC_COLLATE=C \
# #     eza \
# #         -Alh \
# #         --tree \
# #         -L 2 \
# #         --no-user \
# #         --no-time \
# #         --color=always \
# #         --icons=always \
# #         --follow-symlinks \
# #         --group-directories-last \
# #         "$1"
# # }
# # export -f eza_preview2
# #
# # FD_OPTS=(
# #     --hidden
# #     --ignore-case
# #     --follow
# #     --strip-cwd-prefix=always
# #     --full-path
# #     --absolute-path
# #     --type d
# #     --type l
# #     --ignore-file "$FZF_DIR/directory/fd_ignore"
# # )
# #
# # # Open fzf om visueel de map (parent) te selecteren waar de folder moet komen
# # parent_dir=$(cd "$HOME" && fd "${FD_OPTS[@]}" | fzf \
# #     --prompt="Selecteer map om nieuwe folder in te maken ➔ " \
# #     --height=100% \
# #     --layout=reverse \
# #     --border=bottom \
# #     --preview-window=right:66% \
# #     --preview="eza_preview2 {}")
# #
# # # Als er een map is geselecteerd
# # if [ -n "$parent_dir" ]; then
# #     # Vraag om de naam van de nieuwe directory
# #     read -e -p "Naam van de nieuwe directory: " new_name
# #
# #     if [ -n "$new_name" ]; then
# #         # Maak de nieuwe directory aan in de geselecteerde map
# #         mkdir -p "$parent_dir/$new_name"
# #     fi
# # fi
