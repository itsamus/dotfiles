gh_run() {
  local token
  token="$(pass show github/token)"
  GH_TOKEN="$token" gh "$@"
}
