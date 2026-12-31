#!/bin/bash
source "$(dirname "$0")/common.sh" || exit 1

usage() {
    cat <<'HELP'
Usage: ./scripts/install.sh [--preset NAME] [--greeting off|simple|banner]
                            [--dry-run] [--yes]
Presets: original (default), minimal, blaze, rainbow, gradient, ripple, local
--yes accepts replacement after backup and skips all questions.
With no options, choose interactively. The greeting defaults to off.
HELP
}
preset=original
greeting=off
dry=no
yes=no
guided=no
if [[ $# == 0 && -t 0 ]]; then guided=yes; fi
while (( $# )); do
    case $1 in
        --preset) preset=${2:?Missing preset}; shift ;;
        --greeting) greeting=${2:?Missing greeting}; shift ;;
        --dry-run) dry=yes ;;
        --yes) yes=yes ;;
        --help|-h) usage; exit 0 ;;
        *) usage >&2; fail "Unknown option: $1" ;;
    esac
    shift
done
discover
bin=$(command -v ghostty || true)
for app in /Applications/Ghostty.app "$HOME/Applications/Ghostty.app"; do
    if [[ -z $bin && -x $app/Contents/MacOS/ghostty ]]; then bin="$app/Contents/MacOS/ghostty"; fi
done
[[ -x $bin ]] || fail "Install Ghostty from https://ghostty.org/download first."
version=$("$bin" +version | sed -n '1p')
printf '%s • %s\n' "$version" "$(uname -m)"
fonts=$("$bin" +list-fonts)
if ! grep -qx 'JetBrains Mono' <<< "$fonts"; then
    printf 'JetBrains Mono was not found. Ghostty will use a fallback. See docs/installation.md.\n'
fi
if [[ $guided == yes ]]; then
    printf 'Presets: original, minimal, blaze, rainbow, gradient, ripple, local\n'
    read -r -p 'Preset [original] ' answer
    preset=${answer:-original}
    read -r -p 'Zsh greeting (off/simple/banner) [off] ' answer
    greeting=${answer:-off}
fi
case $preset in
    original|blaze|rainbow|gradient|ripple|minimal) ;;
    local)
        local_files=(cursor_blaze_tapered cursor_smear_rainbow_original cursor_smear_gradient)
        for file in "${local_files[@]}"; do plain "$HOME/.config/ghostty/shaders/$file.glsl"; done ;;
    *) fail "Unknown preset. See --help." ;;
esac
case $greeting in
    off) ;;
    simple|banner)
        [[ ${SHELL:-} == */zsh && -x $SHELL ]] || fail "The optional greeting requires Zsh. Use --greeting off."
        [[ $store != *"'"* && $store != *'"'* && $store != *'\'* ]] || fail "Use --greeting off for paths containing quotes or backslashes." ;;
    *) fail "Choose off, simple or banner." ;;
esac
printf 'Preset • %s    Greeting • %s\n' "$preset" "$greeting"
if [[ $current != absent ]]; then
    printf 'Replace the entire config after backup under %s. Existing settings will be inactive.\n' "$store"
fi
if [[ -n $active ]]; then restore_point; fi
"$bin" +validate-config --config-file="$root/config/config.ghostty"
if [[ $preset != local ]]; then "$bin" +validate-config --config-file="$root/presets/$preset.ghostty"; fi
# The entry is reproducible for a given release ID, including paths with spaces.
render_entry() {
    local id=$1 file
    printf '# roy-tirtha/ghostty-config %s\n' "$id"
    cat "$root/config/config.ghostty"
    if [[ $preset == local ]]; then
        for file in "${local_files[@]}"; do
            printf 'custom-shader = ~/.config/ghostty/shaders/%s.glsl\n' "$file"
        done
        echo 'custom-shader-animation = true'
    else
        printf 'config-file = night-owl/%s/presets/%s.ghostty\n' "$id" "$preset"
    fi
    if [[ $greeting != off ]]; then
        echo 'shell-integration = zsh'
        printf "command = shell:/bin/bash --noprofile --norc '%s/%s/launch.sh' %s\n" "$store" "$id" "$greeting"
    fi
}

already_installed() {
    local file
    [[ -n $active ]] || return 1
    render_entry "$active" | cmp -s - "$target" || return 1
    if [[ $preset != local ]]; then
        for file in "presets/$preset.ghostty" shaders/{blaze,rainbow,gradient,ripple}.glsl; do
            cmp -s "$root/$file" "$store/$active/$file" || return 1
        done
    fi
    if [[ $greeting != off ]]; then
        cmp -s "$root/greeting/launch.sh" "$store/$active/launch.sh" || return 1
    fi
    return 0
}

if already_installed; then echo 'Already installed. No changes needed.'; exit 0; fi
if [[ $dry == yes ]]; then echo 'Dry run complete. No installation performed.'; exit 0; fi
if [[ $yes != yes ]]; then
    [[ -t 0 ]] || fail "Review --dry-run first. Non-interactive installation requires --yes."
    read -r -p 'Install these settings? [y/N] ' answer
    [[ $answer == y || $answer == Y ]] || fail "Cancelled."
fi

lock_target
mkdir -p "$store"
release=$(mktemp -d "$store/$(date -u +%Y%m%dT%H%M%SZ).XXXXXX")
id=${release##*/}
if [[ $current != absent ]]; then
    cp -p "$target" "$release/before"
    [[ $(digest "$release/before") == "$current" ]] || fail "Backup verification failed."
    printf 'Backup • %s/before\n' "$release"
fi
printf '%s %s\n' "${baseline:-$id}" "${checksum:-$current}" > "$release/original"
entry="$release/installed"
if [[ $preset != local ]]; then
    mkdir "$release/presets" "$release/shaders"
    cp "$root/presets/$preset.ghostty" "$release/presets/"
    cp "$root"/shaders/{blaze,rainbow,gradient,ripple}.glsl "$release/shaders/"
fi
if [[ $greeting != off ]]; then cp "$root/greeting/launch.sh" "$release/launch.sh"; fi
render_entry "$id" > "$entry"

# Validate from the destination directory so the relative import resolves.
candidate=$(mktemp "$dir/.night-owl-config.XXXXXX")
trap 'rm -f "$candidate"; rmdir "$lock" 2>/dev/null || true' EXIT
cp "$entry" "$candidate"
"$bin" +validate-config --config-file="$candidate"
check_target
mv -f "$candidate" "$target"
printf 'Installed • %s\nQuit and reopen Ghostty. Restore with ./scripts/uninstall.sh\n' "$release"
