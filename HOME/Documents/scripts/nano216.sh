#!/usr/bin/env python3

BASE_16_HEX = [
    "#000000", "#800000", "#008000", "#808000",
    "#000080", "#800080", "#008080", "#c0c0c0",
    "#808080", "#ff0000", "#00ff00", "#ffff00",
    "#0000ff", "#ff00ff", "#00ffff", "#ffffff",
]

CUBE_LEVELS = [0, 95, 135, 175, 215, 255]


def ansi_hex(code: int) -> str:
    if 0 <= code <= 15:
        return BASE_16_HEX[code]
    if 16 <= code <= 231:
        idx = code - 16
        r = CUBE_LEVELS[idx // 36]
        g = CUBE_LEVELS[(idx % 36) // 6]
        b = CUBE_LEVELS[idx % 6]
        return f"#{r:02x}{g:02x}{b:02x}"
    if 232 <= code <= 255:
        gray = 8 + 10 * (code - 232)
        return f"#{gray:02x}{gray:02x}{gray:02x}"
    raise ValueError("Code buiten bereik 0..255")


def fg_for_bg(code: int) -> str:
    hex_val = ansi_hex(code).lstrip("#")
    r, g, b = int(hex_val[0:2], 16), int(hex_val[2:4], 16), int(hex_val[4:6], 16)
    luminance = 0.299 * r + 0.587 * g + 0.114 * b
    return "\033[38;5;0m" if luminance > 135 else "\033[38;5;15m"


def cell(code: int, width: int = 8) -> str:
    reset = "\033[0m"
    fg = fg_for_bg(code)
    top = f"\033[48;5;{code}m{fg}{ansi_hex(code).upper().center(width)}{reset}"
    bot = f"\033[48;5;{code}m{fg}{str(code).center(width)}{reset}"
    return f"{top}\n{bot}"


def print_grid(rows_of_codes: list[list[int]], width: int = 8) -> None:
    for row in rows_of_codes:
        cells = [cell(c, width) for c in row]
        top_line = "".join(c.split("\n")[0] for c in cells)
        bot_line = "".join(c.split("\n")[1] for c in cells)
        print(top_line)
        print(bot_line)


def main() -> None:
    # 1) Bovenste blok: rijen van 12 kleuren (zoals in de kaart)
    top_rows = []
    for band in range(3):
        base = 16 + band * 72
        for row_in_band in range(6):
            row = [base + row_in_band + 6 * col for col in range(12)]
            top_rows.append(row)
    print_grid(top_rows, width=8)
    print()

    # 2) Grijstinten 232..255 (2 rijen van 12)
    gray_rows = [
        list(range(232, 244)),
        list(range(244, 256)),
    ]
    print_grid(gray_rows, width=8)
    print()

    # 3) Systeemkleuren 0..15 (2 rijen van 8, bredere vakken)
    sys_rows = [
        list(range(0, 8)),
        list(range(8, 16)),
    ]
    print_grid(sys_rows, width=12)


if __name__ == "__main__":
    main()


# #!/usr/bin/env bash
# # @name nano216
# # @brief Drukt een 256-kleuren ANSI-palet met hexadecimale waarden af in de terminal.
# # @description Genereert een overzicht van alle 256 ANSI-kleuren (0-255) inclusief
# # hun hexadecimale kleurcode en een automatisch gekozen contrasterende tekstkleur
# # (zwart of wit) voor leesbaarheid.
#
# # Standaard 16 ANSI-kleuren (0-15)
# base16=(
#     "#000000" "#800000" "#008000" "#808000" "#000080" "#800080" "#008080" "#c0c0c0"
#     "#808080" "#ff0000" "#00ff00" "#ffff00" "#0000ff" "#ff00ff" "#00ffff" "#ffffff"
# )
#
# # 6x6x6 RGB-kubus niveaus (16-231)
# levels=(00 5f 87 af d7 ff)
#
# # @section Kleurconversie
# # @description Hulpfuncties voor het omrekenen van ANSI-kleurindexen naar hex-codes.
#
# # @description Zet een 256-kleuren ANSI-index om naar een hexadecimale kleurcode.
# # Ondersteunt de standaard 16 kleuren (0-15), de 6x6x6 RGB-kubus (16-231) en de
# # grijsschaal (232-255).
# # @arg $1 int Kleurindex tussen 0 en 255.
# # @stdout Hexadecimale kleurcode in de vorm `#rrggbb`.
# # @exitcode 0 Altijd bij een geldige aanroep.
# # @example
# #    get_hex 196
# get_hex() {
#     local idx=$1
#     if (( idx < 16 )); then
#         printf "%s" "${base16[$idx]}"
#     elif (( idx < 232 )); then
#         local c=$(( idx - 16 ))
#         local r=$(( c / 36 ))
#         local g=$(( (c % 36) / 6 ))
#         local b=$(( c % 6 ))
#         printf "#%s%s%s" "${levels[$r]}" "${levels[$g]}" "${levels[$b]}"
#     else
#         local gray=$(( (idx - 232) * 10 + 8 ))
#         printf "#%02x%02x%02x" "$gray" "$gray" "$gray"
#     fi
# }
#
# for i in {0..255}; do
#     hex=$(get_hex "$i")
#
#   # Kies contrasterende tekstkleur (zwart of wit) op basis van index/helderheid
#   if (( i == 0 || (i >= 16 && i <= 231 && ((i - 16) % 36) / 6 < 3 && ((i - 16) % 6) < 3 && (i - 16) / 36 < 4) || (i >= 232 && i < 244) )); then
#       fg=37
#   else
#       fg=30
#   fi
#
#   printf "\033[48;5;%dm\033[%dm %3d %-7s \033[0m" "$i" "$fg" "$i" "$hex"
#
#   if (( (i + 1) % 6 == 0 )); then
#       printf "\n"
#   fi
# done
# printf "\n"
