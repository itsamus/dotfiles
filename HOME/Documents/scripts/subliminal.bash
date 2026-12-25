#!/usr/bin/env bash
set -euo pipefail

rtorrent

DOWNLOAD_DIR="$HOME/Downloads/Torrents"

choice=$(printf '%s\n' "nl Subs" "en Subs" "No Subs" | fzf --prompt="SUBS: " --height=10 --border)
case "$choice" in
    "nl Subs")
        lang="nl"
        ;;
    "en Subs")
        lang="en"
        ;;
    "No Subs")
        exit 0
        ;;
esac

target="${1:-}"

if [[ -z "$target" ]]; then
    target=$(find "$DOWNLOAD_DIR" -maxdepth 3 -type f \( -iname "*.mkv" -o -iname "*.mp4" -o -iname "*.avi" -o -iname "*.m4v" -o -iname "*.mov" -o -iname "*.webm" \) \
        | fzf --prompt="Kies bestand: " --height=15 --border)
fi

[[ -n "$target" ]] || exit 0

dir="$(dirname "$target")"
base="$(basename "$target")"
clean_base="${base// /_}"
clean_target="$dir/$clean_base"

if [[ "$target" != "$clean_target" ]]; then
    mv -- "$target" "$clean_target"
    target="$clean_target"
fi

subliminal download -l "$lang" "$target"
