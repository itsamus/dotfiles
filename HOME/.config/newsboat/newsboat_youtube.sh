#!/usr/bin/env bash
set -euo pipefail


URL="${1:-}"

if [[ -z "$URL" ]]; then
    echo "Geen URL opgegeven." >&2
    exit 1
fi

# Open URLs in the browser exept youtube URLs
if [[ ! "${URL,,}" =~ (youtube\.com|youtu\.be|youtube) ]]; then
    nohup /bin/garcon-url-handler "$URL" >/dev/null 2>&1 &
    exit 0
fi

# Check if whiptail is installed
if ! command -v whiptail >/dev/null 2>&1; then
    echo "Fout: 'whiptail' is niet geïnstalleerd." >&2
    exit 1
fi

# Whiptail choice menu
CHOICE=$(whiptail --title "YouTube menu" \
    --menu "CHOOSE ACTION FOR:\n$URL" 15 65 3 \
    "1" "watch" \
    "2" "download video" \
    "3" "download audio" \
    3>&1 1>&2 2>&3) || exit 0

case "$CHOICE" in
    1)
        mpv --ytdl --ytdl-format="bestvideo[height<=?720][fps<=30][vcodec^=avc1]+bestaudio/bestvideo[height<=?720][fps<=30][vcodec!*=av01]+bestaudio/best" "$URL"
        ;;
    2)
        YT_DLP="$HOME/.config/yt-dlp/.venv/bin/yt-dlp"
        ARGS=(--no-playlist --format "bv*+ba/b" --merge-output-format mp4 -o "%(title)s.%(ext)s")
        SUB_ARGS=(--write-subs --write-auto-subs --sub-langs "en" --convert-subs lrc --sleep-subtitles 15)
        DL_PATH="$HOME/Videos"

        "$YT_DLP" "${ARGS[@]}" "${SUB_ARGS[@]}" --ignore-errors -P "$DL_PATH" "$URL"
        ;;
    3)
        YT_DLP="$HOME/.config/yt-dlp/.venv/bin/yt-dlp"
        SUB_ARGS=(--write-subs --write-auto-subs --sub-langs "en" --convert-subs lrc --sleep-subtitles 15)

        if [ -z "${YT_DOWNLOAD_PATH:-}" ]; then
            if [ -d "/mnt/chromeos/shared/removable/music_32GB/Music" ]; then
                YT_DOWNLOAD_PATH="/mnt/chromeos/shared/removable/music_32GB/Music"
            else
                YT_DOWNLOAD_PATH="$HOME/Music"
            fi
        fi
        DL_PATH="$YT_DOWNLOAD_PATH"

        TMP_DIR="$(mktemp -d)"
        trap 'rm -rf "$TMP_DIR"' RETURN

        ARGS=(
            --no-playlist
            --extract-audio
            --audio-format mp3
            --audio-quality 0
            --split-chapters
            --paths "home:$TMP_DIR"
            --paths "chapter:$TMP_DIR/chapters"
            --paths "subtitle:$TMP_DIR"
            --paths "thumbnail:$TMP_DIR"
            -o "%(title)s.%(ext)s"
            -o "chapter:%(section_title)s.%(ext)s"
        )

        "$YT_DLP" "${ARGS[@]}" "${SUB_ARGS[@]}" --ignore-errors "$URL"

        shopt -s nullglob
        CHAPTERS=("$TMP_DIR/chapters/"*.mp3)
        LRC_FILES=("$TMP_DIR/"*.lrc)
        PNG_FILES=("$TMP_DIR/"*.png)

        if ((${#CHAPTERS[@]} > 0)); then
            mv -n "${CHAPTERS[@]}" "$DL_PATH/"

            if ((${#LRC_FILES[@]} > 0)) && command -v python3 >/dev/null 2>&1; then
                META_JSON="$TMP_DIR/meta.json"
                "$YT_DLP" --no-playlist --dump-single-json "$URL" > "$META_JSON" 2>/dev/null || true
                LRC_SRC="${LRC_FILES[0]}"
                python3 - "$META_JSON" "$LRC_SRC" "$DL_PATH" <<'PY'
import json, re, sys
from difflib import SequenceMatcher
from pathlib import Path

meta_path, lrc_path, out_dir = map(Path, sys.argv[1:])
if not meta_path.exists() or not lrc_path.exists():
    sys.exit(0)

data = json.loads(meta_path.read_text(encoding="utf-8", errors="ignore"))
chapters = data.get("chapters") or []
if not chapters:
    sys.exit(0)

mp3_files = sorted(out_dir.glob("*.mp3"))
if not mp3_files:
    sys.exit(0)

def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]+", "", s.lower())

ts_re = re.compile(r"\[(\d+):(\d+(?:\.\d+)?)\]")
lines = lrc_path.read_text(encoding="utf-8", errors="ignore").splitlines()

parsed = []
for line in lines:
    matches = list(ts_re.finditer(line))
    if not matches:
        continue
    text = ts_re.sub("", line).strip()
    for m in matches:
        t = int(m.group(1)) * 60 + float(m.group(2))
        parsed.append((t, text))

remaining_mp3s = list(mp3_files)
used_stems = set()

for idx, ch in enumerate(chapters):
    start = float(ch.get("start_time") or 0)
    end = float(ch.get("end_time") or 10**12)
    title = ch.get("title") or f"chapter_{idx+1:02d}"
    title_norm = norm(title)

    best_mp3 = None
    best_score = -1.0
    for cand in remaining_mp3s:
        cand_norm = norm(cand.stem)
        if title_norm and (title_norm in cand_norm or cand_norm in title_norm):
            score = 1.0 + SequenceMatcher(None, title_norm, cand_norm).ratio()
        else:
            score = SequenceMatcher(None, title_norm, cand_norm).ratio()
        if score > best_score:
            best_score = score
            best_mp3 = cand

    if best_mp3 is None:
        continue

    remaining_mp3s.remove(best_mp3)
    used_stems.add(best_mp3.stem)

    out_lines = []
    for t, text in parsed:
        if start <= t < end:
            rel = max(0.0, t - start)
            mins = int(rel // 60)
            secs = rel - mins * 60
            out_lines.append(f"[{mins:02d}:{secs:05.2f}]{text}")
    if out_lines:
        (out_dir / f"{best_mp3.stem}.en.lrc").write_text("\n".join(out_lines) + "\n", encoding="utf-8")

# Ruim eventuele oude .en.lrc-bestanden op die niet meer bij een .mp3 horen
for lrc in out_dir.glob("*.en.lrc"):
    stem = lrc.stem[:-3] if lrc.stem.endswith(".en") else lrc.stem
    if stem not in used_stems and lrc.resolve() != lrc_path.resolve():
        lrc.unlink(missing_ok=True)
PY
            fi

            if ((${#PNG_FILES[@]} > 0)); then
                PNG_SRC="${PNG_FILES[0]}"
                for mp3 in "$DL_PATH/"*.mp3; do
                    base="${mp3%.mp3}"
                    [[ -e "$base.png" ]] || cp -n "$PNG_SRC" "$base.png"
                done
            fi
        else
            for f in "$TMP_DIR/"*; do
                [[ -f "$f" ]] && mv -n "$f" "$DL_PATH/"
            done
        fi
        shopt -u nullglob
        ;;
esac
