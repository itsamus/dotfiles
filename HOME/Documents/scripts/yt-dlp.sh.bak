#!/usr/bin/env bash

source "$XDG_CONFIG_HOME/yt-dlp/.venv/bin/activate"

# Check if whiptail is installed
if ! command -v whiptail &> /dev/null; then
    echo "Fout: whiptail is niet geïnstalleerd."
    exit 1
fi

# 1.Main-Menu
CHOICE=$(whiptail --title "YT-DLP" --menu "Choose download option:" 15 60 3 \
    "1" "Download a video" \
    "2" "Download audio (single)" \
    "3" "Download audio (multi)" 3>&1 1>&2 2>&3)

if [ $? -ne 0 ]; then
    echo "Cancelled by user"
    exit 0
fi

case $CHOICE in
    1) 
        CHOICE_ARGS=(--no-playlist --format "bv*+ba/b*" --merge-output-format mp4 -o "%(title)s.%(ext)s")
        YT_DOWNLOAD_PATH="$HOME/Videos"
        ;;
    2) 
        CHOICE_ARGS=(--no-playlist --extract-audio --audio-format mp3 --audio-quality 0)
        ;;
    3) 
        CHOICE_ARGS=(--yes-playlist --extract-audio --audio-format mp3 --audio-quality 0)
        ;;
    *)
        echo "Invalid choice"
        exit 1
        ;;
esac

if [ -z "${YT_DOWNLOAD_PATH:-}" ]; then
    if [ -d "/mnt/chromeos/shared/removable/music_32GB/Music" ]; then
        YT_DOWNLOAD_PATH="/mnt/chromeos/shared/removable/music_32GB/Music"
    else
        YT_DOWNLOAD_PATH="$HOME/Music"
    fi
fi


## ─────────────────────────────────────────────────────────────────────────────
# 2.Inputbox-Download-Path
DOWNLOAD_PATH=$(whiptail --title "Download Path" --inputbox "Path to save the downloads:" 10 60 "$YT_DOWNLOAD_PATH" 3>&1 1>&2 2>&3)

if [ $? -ne 0 ]; then
    echo "Cancelled by user"
    exit 0
fi


## ─────────────────────────────────────────────────────────────────────────────
# 3.Inputbox-URL
VIDEO_URL=$(whiptail --title "URL" --inputbox "Insert URL" 10 60 "" 3>&1 1>&2 2>&3)

if [ $? -ne 0 ] || [ -z "$VIDEO_URL" ]; then
    echo "Cancelled by user or no URL was provided"
    exit 0
fi


## ─────────────────────────────────────────────────────────────────────────────

SUB_ARGS=(--write-subs --write-auto-subs --sub-langs "en" --convert-subs lrc --sleep-subtitles 15)

## ─────────────────────────────────────────────────────────────────────────────
# 4.Execute yt-dlp
yt-dlp "${CHOICE_ARGS[@]}" "${SUB_ARGS[@]}" --ignore-errors -P "$DOWNLOAD_PATH" "$VIDEO_URL"

echo -e "\nthis was executed with an alias that ran a script\n"


## ─────────────────────────────────────────────────────────────────────────────
