GH_RUN() {
    local token
    token="$(pass github/token)"
    GH_TOKEN="$token" command gh "$@"
}
