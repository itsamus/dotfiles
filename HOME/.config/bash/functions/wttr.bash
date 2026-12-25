wttr() {
    local location="${*// /+}"
    curl "v2d.wttr.in/$location"
}
