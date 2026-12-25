#!/usr/bin/env -S bash
## ────────────────╮
## FZF-directories │
## ────────────────┴────────────────────────────────────────────────────────────
## This script is for the "$Directories" option of fzf.

## Table of Contents

## 1.VARS

FZF_DIR="$HOME/.config/fzf"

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

## ─────────────────────────────────────────────────────────────────────────────

## 2.FD-OPTIONS

FD_OPTS=(

# Include hidden files and directories in the search results (default: hidden files and directories are skipped). The flag can be overridden with '--no-hidden'.
# Ignored files are still excluded unless --no-ignore or --no-ignore-vcs is also used.
--hidden


# Perform a case-insensitive search. By default, fd uses case-insensitive searches, unless the pattern contains an uppercase character (smart case).
--ignore-case


# Perform a glob-based search instead of a regular expression search.  If combined with the '--full-path' option, '**' can be used to match multiple path  compo‐
# nents.
# --glob


# Perform a regular-expression based search (default). This can be used to override --glob.
# --regex


# Shows the full path starting from the root as opposed to relative paths.  The flag can be overridden with '--relative-path'.
--absolute-path


# By default, fd does not descend into symlinked directories. Using this flag, symbolic links are also traversed. The flag can be overridden with '--no-follow'.
--follow


# By default, the search pattern is only matched against the filename (or directory name). Using this flag, the pattern is matched against the full path.
# --full-path


# By default, relative paths are prefixed with './' when -x/--exec, -X/--exec-batch, or -0/--print0 are given, to reduce the risk of a path starting with '-' be‐
# ing treated as a command line option. Use this flag to change this behavior. If this flag is used without a value, it is equivalent to passing "always". Possi‐
# ble values are:
# never  Never strip the ./ at the beginning of paths
# always Always strip the ./ at the beginning of paths
# auto   Only strip if used with --exec, --exec-batch, or --print0. That is, it resets to the default behavior.
--strip-cwd-prefix=always


# Filter search by type:
# This option can be specified more than once to include multiple file types.  Searching for '--type file --type symlink' will show both regular files as well as
# symlinks.  Note  that  the 'executable' and 'empty' filters work differently: '--type executable' implies '--type file' by default. And '--type empty' searches
# for empty files and directories, unless either '--type file' or '--type directory' is specified in addition.
# file-types
# f, regular files
# d, directories
# l, symbolic links
# b, block devices
# c, character devices
# s, sockets
# p, named pipes (FIFOs)
# x, executable (files)
# e, empty files or directories
--type d
# --type l


# Filter search results by file extension ext.  This option can be used repeatedly to allow for multiple possible file extensions.
# If you want to search for files without extension, you can use the regex '^[^.]+$' as a normal search pattern.
# --extension ext


# Exclude files/directories that match the given glob pattern.  This overrides any other ignore logic.  Multiple exclude patterns can be specified.  Examples:
#   --exclude '*.pyc'
#   --exclude node_modules
# --exclude pattern


# Add a custom ignore-file in '.gitignore' format.  These files have a low precedence.
--ignore-file "$FZF_DIR/directory/fd_ignore"


# Declare when to colorize search results:
# auto   Colorize output when standard output is connected to terminal (default).
# never  Do not colorize output.
# always Always colorize output.
# --color when


# Change  the  current  working directory of fd to the provided path. This means that search results will be shown with respect to the given base path. Note that
# relative paths which are passed to fd via the positional path argument or the --search-path option will also be resolved relative to this directory.
# --base-directory path


# Provide paths to search as an alternative to the positional path argument. Changes the usage to ´fd  [FLAGS/OPTIONS]  --search-path  PATH  --search-path  PATH2
# [PATTERN]´
# --search-path search-path

)


## ─────────────────────────────────────────────────────────────────────────────
## 3.FZF-OPTIONS

FZF_OPTS=(

--color='fg:#515151'
--color='list-fg:#d0d0d0'
--color='bg:-1'
--color='list-bg:-1'
--color='gutter:-1'
--color='border:#515151'
--color='label:#00FF00'
--color='spinner:#000000'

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
--color='marker:#ff5050'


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
--color='prompt:#d0d0d0:bold'
--color='query:#ff5050:italic'


# Draw border around the input section
--input-border=top


# Label to print on the input border
# --input-label[=LABEL]


# Position of the input label
# --input-label-pos[=N[:top|bottom]]


# Determines the display style of the finder info. (e.g. match counter, loading indicator, etc.)
# default              On the left end of the horizontal separator
# right                On the right end of the horizontal separator
# hidden               Do not display finder info
# inline               After the prompt with the default prefix ' < '
# inline:PREFIX        After the prompt with a non-default prefix
# inline-right         On the right end of the prompt line
# inline-right:PREFIX  On the right end of the prompt line with a custom prefix
--info=inline-right


# Command to generate the finder info line. The command runs synchronously and blocks the UI until completion, so make sure that it's fast. ANSI color codes  are
# supported.  $FZF_INFO  variable  is  set to the original info text.  For additional environment variables available to the command, see the section ENVIRONMENT
# VARIABLES EXPORTED TO CHILD PROCESSES.
--info-command='printf "\033[38;2;208;208;208m%s/%s\033[0m" "$FZF_POS" "$FZF_MATCH_COUNT"'
--color='info:#d0d0d0'






## ─────────────────────────────────────────────────────────────────────────────
## 2.3.3.HEADER

# The given string will be printed as the sticky header. The lines are displayed in the given order from top to bottom regardless of --layout option, and are not
# affected by --with-nth. ANSI color codes are processed even when --ansi is not set.
--header="enter:Execute"
--color='header:#d0d0d0'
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
--preview="eza_preview2 {}"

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

--preview-window=right:66%





## ─────────────────────────────────────────────────────────────────────────────
## 2.5.BINDINGS

# --bind="ctrl-f:execute($FZF_DIR/file/fzf_file.sh)+abort"
# # --bind="ctrl-s:execute($FZF_DIR/executable/fzf_executable.sh)+abort"
# --bind="ctrl-d:execute($FZF_DIR/directory/fzf_directory.sh)+abort"
# # --bind="ctrl-m:execute($FZF_DIR/m1_script.sh)+abort"
# --bind="ctrl-w:execute($FZF_DIR/wiki/fzf_wiki.sh)+abort"
#
# --bind="alt-d:execute(echo -e 'No\nYes' | fzf | grep -qx 'Yes' && rm -rf {+})+abort"
# --bind="alt-m:execute(dest=\$(bash \"$FZF_DIR/file/commands/move_files.sh\") && [[ -n \"\$dest\" ]] && mv {+} \"\$dest\")+become(bash \"$FZF_DIR/file/fzf_file.sh\")"
# --bind="alt-n:execute(bash \"$FZF_DIR/file/commands/rename_files.sh\" {+})+become(bash \"$FZF_DIR/file/fzf_file.sh\")"
#
# --bind="esc:execute($FZF_DIR/start-list.sh)+abort"
# --bind="enter:execute(nvim {+})"
#
# --bind="ctrl-c:ignore"


## ─────────────────────────────────────────────────────────────────────────────
## 2.6.BOOLEAN OPTIONS

# Enable multi-select with tab/shift-tab. It optionally takes an integer argument which denotes the maximum number of items that can be selected.
--multi


# Disable multi-select
# --no-multi


# Reverse the order of the input
# --tac


)
## ─────────────────────────────────────────────────────────────────────────────










## 2.7 RUN-COMMAND

cd "$HOME" 
fd "${FD_OPTS[@]}" | fzf "${FZF_OPTS[@]}"

## ─────────────────────────────────────────────────────────────────────────────
