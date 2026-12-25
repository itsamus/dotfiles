#!/usr/bin/env bash

# De map waar je cursor op staat komt binnen via het eerste argument ($1)
target_dir="$1"

if [ -z "$target_dir" ] || [ ! -d "$target_dir" ]; then
    exit 0
fi

dir_name=$(basename "$target_dir")

# Gebruik fzf voor een strakke Ja/Nee keuze
choice=$(printf "Nee\nJa\n" | fzf \
    --prompt="Verwijder '${dir_name}' permanent? ➔ " \
    --height=6 \
    --layout=reverse \
    --border=rounded \
    --color='prompt:#ff5050:bold,pointer:#ff5050,current-fg:#ff5050:bold')

# Als je kiest voor "Ja", voer dan de verwijdering uit
if [ "$choice" = "Ja" ]; then
    rm -rf "$target_dir"
fi

# #!/usr/bin/env bash
#
# # De map waar je cursor op staat komt binnen via het eerste argument ($1)
# target_dir="$1"
#
# if [ -z "$target_dir" ] || [ ! -d "$target_dir" ]; then
#     exit 0
# fi
#
# dir_name=$(basename "$target_dir")
#
# # Vraag om bevestiging om ongelukken te voorkomen
# echo "=================================================="
# echo " LET OP: Je staat op het punt een map te verwijderen!"
# echo " Map: $target_dir"
# echo "=================================================="
# read -p "Weet je zeker dat je deze map (inclusief inhoud) wilt verwijderen? (y/N): " confirm
#
# if [[ "$confirm" =~ ^[Yy]$ ]]; then
#     rm -rf "$target_dir"
#     echo "Map '$dir_name' is succesvol verwijderd."
#     sleep 1
# else
#     echo "Verwijderen geannuleerd."
#     sleep 1
# fi
