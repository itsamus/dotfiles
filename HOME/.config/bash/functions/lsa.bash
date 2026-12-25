lsa() {
    LC_COLLATE=C \
    eza \
    -Alg \
    --color=auto \
    --icons=never \
    --follow-symlinks \
    --group-directories-first
}
#
#
#
# lsa() {
#     local hide_dotfiles=""
#     [[ "$PWD" == "$HOME" ]] && hide_dotfiles="--ignore-glob=.config|.local|.cache|.languages|.deno|go"
#
#     LC_COLLATE=C \
#     eza \
#     -Al \
#     --no-user \
#     --no-time \
#     --color=always \
#     --icons=always \
#     --follow-symlinks \
#     --group-directories-last \
#     $hide_dotfiles
# }
