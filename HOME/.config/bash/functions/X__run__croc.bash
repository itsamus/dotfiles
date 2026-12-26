RUN__CROC() {
    local secret
    secret="$(pass Connections/croc_secret)"
    CROC_SECRET="$secret" command croc "$@"
}
