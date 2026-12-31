owl_greet() {
  emulate -L zsh
  local -a shades=(191\;245\;249 168\;230\;239 144\;214\;230 121\;199\;220 97\;183\;211 74\;168\;201)
  local line art
  local -i i=1 rows cols
  read -r rows cols <<< "$(stty size 2>/dev/null)" || return 0
  # The initial macOS surface can report a temporary, narrow grid.
  if [[ $2 == startup ]] && (( cols < 90 || rows < 21 )); then
    repeat 8; do
      sleep 0.04
      read -r rows cols <<< "$(stty size 2>/dev/null)" || return 0
      (( cols >= 90 && rows >= 21 )) && break
    done
  fi
  (( cols >= 10 && rows >= 4 )) || return 0
  if [[ $1 == big ]] && (( cols >= 32 && rows >= 14 && $+commands[figlet] )); then
    art=$(command figlet -w "$cols" -f "$owl_dir/owl.flf" OWL)
  fi
  if [[ -n $art ]]; then
    for line in "${(@f)art}"; do
      printf '\033[1;38;2;%sm%s\033[0m\n' "$shades[i++]" "$line"
    done
    printf '\033[38;5;60m       M A C\033[0m\n'
  else
    printf '\033[1;3;38;2;94;201;214mNIGHT OWL\033[0m\n'
  fi
  if (( cols >= 90 && rows >= 21 + i - 1 && $+commands[fastfetch] )); then
    print
    command fastfetch --config "$owl_dir/fastfetch.jsonc" --logo "$owl_dir/owl.txt" --logo-type file
    printf '\033[3;38;5;60maccess granted, welcome back\033[0m\n'
  fi
}
