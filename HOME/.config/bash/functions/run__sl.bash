RUN__SL() {
    local key
    key="$(pass api/simplelogin/api)"
    SIMPLELOGIN_API_KEY="$key" SL_API_KEY="$key" command sl "$@"
}
