RUN__GH() {
    local token
    token="$(pass github/token)"
    GH_TOKEN="$token" command gh "$@"
}
