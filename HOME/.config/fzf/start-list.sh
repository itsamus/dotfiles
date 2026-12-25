#!/usr/bin/env -S bash
## ────────────────────╮
## FZF_Start-up Script │
## ────────────────────┴────────────────────────────────────────────────────────
## This is a startup script for fzf to select an option.


## Table of Contents

## 1.VARS
FZF_DIR="$HOME/.config/fzf"
IMAGE_DIR="$FZF_DIR/preview-images"


## ─────────────────────────────────────────────────────────────────────────────
## 2.FZF-OPTS

FZF_OPTS=(

--color='fg:#515151'
--color='list-fg:#d0d0d0'
--color='bg:-1'
--color='list-bg:-1'
--color='gutter:-1'
--color='border:#515151'
--color='label:#00FF00'
--color='spinner:#d0d0d0'

## ─────────────────────────────────────────────────────────────────────────────
## 2.1.STANDARD-SETTINGS

# Extended-search mode. Enabled by default. You can disable it with +x or --no-extended.
--extended

# Enable exact-match
--exact


# Case-insensitive match (default: smart-case match)
--ignore-case


# Case-sensitive match
# --no-ignore-case


# Smart-case match (default). In this mode, the search is case-insensitive by default, but it becomes case-sensitive if the query contains any uppercase letters.
--smart-case


# Do not normalize latin script letters for matching.
# --literal


# Fuzzy matching algorithm (default: v2)
# v2     Optimal scoring algorithm (quality)
# v1     Faster but not guaranteed to find the optimal result (performance)
--algo=v2


# Enable processing of ANSI color codes
--ansi 


# Do not use bold text
--no-bold


# Display fzf window below the cursor with the given height instead of using the full screen.
--height=100%


# Choose the layout (default: default)
# default       Display from the bottom of the screen
# reverse       Display from the top of the screen
# reverse-list  Display from the top of the screen, prompt at the bottom
--layout=reverse


# Draw border around the finder
# rounded       Border with rounded corners (default)
# sharp         Border with sharp corners
# bold          Border with bold lines
# double        Border with double lines
# block         Border using block elements; suitable when using different background colors
# thinblock     Border using legacy computing symbols; may not be displayed on some terminals
# horizontal    Horizontal lines above and below the finder
# vertical      Vertical lines on each side of the finder
# top (up)
# bottom (down)
# left
# right
# none
--border=bottom
--color='border:#515151'


# Label to print on the horizontal border line.
--border-label="[ \C: [Files] ── [E]xecutables ── [D]irectories ── [U]ser ── [W]iki ── [M]anpages ]"
--color='label:#D0D0D0'


# Position of the border label on the border line. Specify a positive integer as the column position from the left. Specify a negative integer to right-align the
# label. Label is printed on the top border line by default, add :bottom to put it on the border line on the bottom. The default value 0 (or center) will put the
# label at the center of the border line.
--border-label-pos=6:bottom


# Highlight the whole current line
--highlight-line


# Enable cyclic scroll
--cycle


# Render empty lines between each item
--gap=1


# The given string will be repeated to draw a horizontal line on each gap (default: '┈' or '-' depending on --no-unicode).
--gap-line="─"
--color='gap-line:#515151'


# Number of screen lines to keep above or below when scrolling to the top or to the bottom (default: 3).
--scroll-off=1


# Disable horizontal scroll
# --no-hscroll


# Number  of  screen columns to keep to the right of the highlighted substring (default: 10). Setting it to a large value will cause the text to be positioned on
# the center of the screen.
# --hscroll-off=COLS


# Pointer to the current line (default: '▌' or '>' depending on --no-unicode)
--pointer=" 󰜃"
--color='pointer:#000000'

# Multi-select marker (default: '┃' or '>' depending on --no-unicode)
--marker=" "
--color='marker:#000000'


# Number of spaces for a tab character (default: 8)
--tabstop=4


# Do not display scrollbar. A synonym for --scrollbar=''
--no-scrollbar


## ─────────────────────────────────────────────────────────────────────────────
## 2.2.INPUT

# Disable  and  hide  the  input  section.  You can no longer type in queries. To trigger a search, use search action. You can later show the input section using
# show-input or toggle-input action, and hide it again using hide-input, or toggle-input.
# --no-input


# Input prompt (default: '> ')
--prompt=">>> "
--color='prompt:#ff5050:bold'
--color='query:#d0d0d0:italic'


# Determines the display style of the finder info. (e.g. match counter, loading indicator, etc.)
# default              On the left end of the horizontal separator
# right                On the right end of the horizontal separator
# hidden               Do not display finder info
# inline               After the prompt with the default prefix ' < '
# inline:PREFIX        After the prompt with a non-default prefix
# inline-right         On the right end of the prompt line
# inline-right:PREFIX  On the right end of the prompt line with a custom prefix
--info=hidden


# Command to generate the finder info line. The command runs synchronously and blocks the UI until completion, so make sure that it's fast. ANSI color codes  are
# supported.  $FZF_INFO  variable  is  set to the original info text.  For additional environment variables available to the command, see the section ENVIRONMENT
# VARIABLES EXPORTED TO CHILD PROCESSES.
# --info-command='echo -e "\x1b[33;1m$FZF_POS\x1b[m/$FZF_INFO"'
# --color='info:#000000'


# Draw border around the input section
# --input-border[=STYLE]

# Label to print on the input border
# --input-label[=LABEL]

# Position of the input label
# --input-label-pos[=N[:top|bottom]]




## ─────────────────────────────────────────────────────────────────────────────
## 2.3.BORDERS
## 2.3.1.FULL-BODERS



## ─────────────────────────────────────────────────────────────────────────────
## 2.3.2.INPUT-BORDER

# Draw border around the input section
--input-border=top

# Label to print on the input border
# --input-label[=LABEL]

# Position of the input label
# --input-label-pos[=N[:top|bottom]]


## ─────────────────────────────────────────────────────────────────────────────
## 2.3.3.HEADER

# The given string will be printed as the sticky header. The lines are displayed in the given order from top to bottom regardless of --layout option, and are not
# affected by --with-nth. ANSI color codes are processed even when --ansi is not set.
--header="HALLO"
--color='header:#FFFFFF'
--color='header-bg:#000000'

# Print header before the prompt line
--header-first


# Label to print on the header border
# --header-label="JOEPIE"
# --color='header-label:#000000'

# Position of the header label
# --header-label-pos[=N[:top|bottom]]


## ─────────────────────────────────────────────────────────────────────────────
## 2.3.4.LIST BORDER

# Draw border around the list section
--list-border=rounded

# Label to print on the list border
--list-label="[START]"

# --color='list-label=#000000'

# Position of the list label
--list-label-pos=6:bottom


# --color='list-fg:#d0d0d0,list-bg:-1'
# --color='current-fg:#ff5050:bold,current-bg:-1'
--color='current-fg:#000000:bold,current-bg:#ff5050'
# --color='current-hl:#fdb082:italic'
--color='hl:#ff5050:italic'


## ─────────────────────────────────────────────────────────────────────────────
## 2.4.PREVIEW-WINDOW

# Execute the given command for the current line and display the result on the preview window. {} in the command is the placeholder that is replaced to the  sin‐
# gle-quoted  string of the current line. To transform the replacement string, specify field index expressions between the braces (See FIELD INDEX EXPRESSION for
# the details).
--preview="
case {} in
    Files)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/file_icon.png\"
        ;;
    Executables)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/executable_icon.png\"
        ;;
    Directories)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/directory_icon.png\"
        ;;
    Mail)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/mail_icon.png\"
        ;;
    Music)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/music_icon.png\"
        ;;
    User)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/user_icon.png\"
        ;;
    Wiki)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/wiki_icon.png\"
        ;;
    Manpages)
        kitten icat --clear --transfer-mode=memory --stdin=no --place=\"\${FZF_PREVIEW_COLUMNS}x\${FZF_PREVIEW_LINES}@0x0\" --scale-up --align center \"$IMAGE_DIR/manpage_icon.png\"
        ;;
    *)
        echo \"Geen preview voor {}\"
        ;;
esac
"

# Short  for --preview-window=border-STYLE. In addition to the other styles, line style is also supported for preview border, which draws a single separator line
# between the preview window and the rest of the interface.
--preview-border=rounded


# Label to print on the horizontal border line of the preview window.
# --preview-label[=LABEL]


# Position of the border label on the border line of the preview window. Specify a positive integer as the column position from the left. Specify a negative  in‐
# teger to right-align the label. Label is printed on the top border line by default, add :bottom to put it on the border line on the bottom. The default value 0
# (or center) will put the label at the center of the border line.
# --preview-label-pos[=N[:top|bottom]]


# POSITION: (default: right)
# up
# down
# left
# right
# --preview-window=[POSITION][,SIZE[%]][,border-STYLE][,[no]wrap][,[no]follow][,[no]cycle][,[no]info][,[no]hidden][,+SCROLL[OFFSETS][/DENOM]][,~HEADER_LINES][,default][,<SIZE_THRESHOLD(ALTERNATIVE_LAYOUT)]

--preview-window=right:33%





## ─────────────────────────────────────────────────────────────────────────────
## 2.5.BINDINGS

# --bind="ctrl-f:execute($FZF_DIR/file/fzf_file.sh)"
# # --bind="ctrl-s:execute($FZF_DIR/executable/fzf_executable.sh)"
# --bind="ctrl-d:execute($FZF_DIR/directory/fzf_directory.sh)"
# # --bind="ctrl-m:execute($FZF_DIR/m1_script.sh)"
# --bind="ctrl-w:execute($FZF_DIR/wiki/fzf_wiki.sh)"
# --bind="esc:abort"
# --bind="ctrl-c:ignore"


## ─────────────────────────────────────────────────────────────────────────────
## 2.6.BOOLEAN OPTIONS

# Enable multi-select with tab/shift-tab. It optionally takes an integer argument which denotes the maximum number of items that can be selected.
# --multi

# Disable multi-select
--no-multi

# Reverse the order of the input
# --tac  


## ─────────────────────────────────────────────────────────────────────────────

)


## ─────────────────────────────────────────────────────────────────────────────
## 2.7.CHOICE-LIST

CHOICE=$(printf "Files\n\
Executables\n\
Directories\n\
Mail\n\
Music\n\
User\n\
Wiki\n\
Manpages" | fzf "${FZF_OPTS[@]}")
case "$CHOICE" in
    Files)
        $FZF_DIR/file/fzf_file.sh
        ;;
    Executables)
        $FZF_DIR/executable/fzf_executable.sh
        ;;
    Directories)
        $FZF_DIR/directory/fzf_directory.sh
        ;;
    Mail)
        $FZF_DIR/mail/fzf_mail.sh
        ;;
    Music)
        $FZF_DIR/music/fzf_music.sh
        ;;
    User)
        $FZF_DIR/user/fzf_user.sh
        ;;
    Wiki)
        $FZF_DIR/wiki/fzf_wiki.sh
        ;;
    Manpages)
        $FZF_DIR/manpage/fzf_manpage.sh
        ;;
    *)
        ;;
esac


## ─────────────────────────────────────────────────────────────────────────────
## 99.DDDDDD
#
#
#
# # # Choose scoring scheme tailored for different types of input.
# # #
# # # default
# # # Generic scoring scheme designed to work well with any type of input.
# # #
# # # path
# # # Additional  bonus  point is only given to the characters after path separator.  You might want to choose this scheme over default if you have many files
# # # with spaces in their paths. This also sets --tiebreak=pathname,length, to prioritize matches occurring in the tail element of a file path.
# # #
# # # history
# # # Scoring scheme well suited for command history or any input where chronological ordering is important. No additional bonus points are given so  that  we
# # # give more weight to the chronological ordering. This also sets --tiebreak=index.
# # #
# # # fzf chooses path scheme when the input is a TTY device, where fzf would start its built-in walker or run $FZF_DEFAULT_COMMAND, and there is no reload or trans‐
# # # form action bound to start event. Otherwise, it chooses default scheme.
# # --scheme=SCHEME
#
#
# # Comma-separated list of sort criteria to apply when the scores are tied.
# #
# # length   Prefers line with shorter length
# # chunk    Prefers line with shorter matched chunk (delimited by whitespaces)
# # pathname Prefers line with matched substring in the file name of the path
# # begin    Prefers line with matched substring closer to the beginning
# # end      Prefers line with matched substring closer to the end
# # index    Prefers line that appeared earlier in the input stream
# #
# # - Each criterion should appear only once in the list
# # - index is only allowed at the end of the list
# # - index is implicitly appended to the list when not specified
# # - Default is length (or equivalently length,index)
# # - If end is found in the list, fzf will scan each line backwards
# # --tiebreak=CRI[,..]
#
#
# # GLOBAL STYLE
# # Apply a style preset [default|minimal|full[:BORDER_STYLE]]
# # --style=PRESET
#
#
# Color configuration. The name of the base color scheme is followed by custom color mappings.
# COLOR NAMES:
#     selected-fg       Selected line text
#     selected-bg       Selected line background
#   input-bg            Input window background (--input-border)
# hl                    Highlighted substrings
#   selected-hl         Highlighted substrings in the selected line
# current-fg (fg+)      Text (current line)
# current-bg (bg+)      Background (current line)
# current-hl (hl+)      Highlighted substrings (current line)

# ANSI ATTRIBUTES: (Only applies to foreground colors)
# regular    Clears previously set attributes; should precede the other ones
# bold
# underline
# reverse
# dim
# italic
# strikethrough
# --color=[BASE_SCHEME][,COLOR_NAME[:ANSI_COLOR][:ANSI_ATTRIBUTES]]...


## ─────────────────────────────────────────────────────────────────────────────
