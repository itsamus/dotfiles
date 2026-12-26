RUN__DEEPL() {
    local api
    api="$(pass api/deepl/api)"
    DEEPL_API_KEY="$api" command deepl "$@"
}
