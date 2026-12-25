#!/usr/bin/env bash

files=("$@")

if [ ${#files[@]} -eq 0 ]; then
    exit 0
fi

if [ ${#files[@]} -eq 1 ]; then
    # --- ÉÉN BESTAND ---
    f="${files[0]}"
    dir=$(dirname "$f")
    base=$(basename "$f")

    read -e -i "$base" -p "Nieuwe naam: " newname
    if [[ -n "$newname" && "$newname" != "$base" ]]; then
        mv "$f" "$dir/$newname"
    fi

else
    # --- MEERDERE BESTANDEN (Scratchpad) ---
    tmpfile=$(mktemp --suffix=.sh)

    # Schrijf de template in één keer veilig weg (geen ongewenste variabele-expansie dankzij 'EOF')
    cat << 'EOF' > "$tmpfile"
#!/usr/bin/env bash
# ==============================================================================
# SCRATCHPAD: Schrijf hieronder je for-loop om bestanden te hernoemen.
# Sla het bestand op en sluit nvim om het uit te voeren.
# ==============================================================================


# Voorbeeld (ont-commentarieer en pas aan):
for f in "$@"; do
    dir=$(dirname "$f")
    base=$(basename "$f")
    # Vervang 'test' door jouw nieuwe tekst (bijv. 'prod')
#     newbase="${base//test/prod}"
    newbase="${base%.yaml}.sh"
    mv "$f" "$dir/$newbase"
done

# Typ je actieve code hieronder:
EOF

    # Voeg de lijst met geselecteerde bestanden toe onderaan als geheugensteuntje
    echo "" >> "$tmpfile"
    echo "# ------------------------------------------------- " >> "$tmpfile"
    echo "# Geselecteerde bestanden:" >> "$tmpfile"
    for f in "${files[@]}"; do
        echo "#   $f" >> "$tmpfile"
    done

    # Open nvim
    ${EDITOR:-nvim} "$tmpfile"

    # Voer het script uit als het bestand nog bestaat
    if [ -f "$tmpfile" ]; then
        bash "$tmpfile" "${files[@]}"
        rm -f "$tmpfile"
    fi
fi
