pwd() {
  local dir home="${HOME%/}"
  dir="$(builtin pwd "$@")" || return

  if [[ -n "$home" && "$dir" == "$home" ]]; then
    print -r -- "~"
  elif [[ -n "$home" && "$dir" == "$home/"* ]]; then
    print -r -- "~${dir#$home}"
  else
    print -r -- "$dir"
  fi
}
