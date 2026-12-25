__DDGR() {
    local opts=(
        --num 9
        --colors iXefix
    )
    command ddgr "${opts[@]}" "$@"
}

__DDGR "$@"
