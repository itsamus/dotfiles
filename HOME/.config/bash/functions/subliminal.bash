_subliminal_mkv() {
  local has_lang=0
  local has_mkv=0
  local arg
  local -a other_args=()
  local -a mkv_args=()

  for arg in "$@"; do
    case "$arg" in
      -l|--language|-l=*|--language=*)
        has_lang=1
        other_args+=("$arg")
        ;;
      *.mkv)
        has_mkv=1
        mkv_args+=("$arg")
        ;;
      *)
        other_args+=("$arg")
        ;;
    esac
  done

  if [[ "$has_mkv" -eq 1 ]]; then
    if [[ "$has_lang" -eq 0 ]]; then
      local choice
      choice=$(printf "nl\nen\n" | fzf --prompt="Ondertitelingstaal (.mkv): " --height=30% --reverse)

      case "$choice" in
        nl|en)
          /bin/subliminal download -l "$choice" "${other_args[@]}" "${mkv_args[@]}"
          return
          ;;
        *)
          echo "Geen taal gekozen. Opdracht afgebroken." >&2
          return 1
          ;;
      esac
    else
      /bin/subliminal download "${other_args[@]}" "${mkv_args[@]}"
      return
    fi
  fi

  /bin/subliminal "$@"
}
