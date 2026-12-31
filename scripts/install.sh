#!/bin/bash
source "$(dirname "$0")/common.sh" || exit 1

source "$root/scripts/dependencies.sh" || exit 1

usage() {
    cat <<'HELP'
Usage: ./scripts/install.sh [--profile core|complete] [--preset NAME]
                            [--dry-run] [--yes]
Presets: original (default), minimal, blaze, rainbow, gradient, ripple, local
--yes accepts replacement after backup and skips all questions.
With no options, choose interactively. Core uses your existing shell. Complete downloads isolated Zsh plugins.
HELP
}
preset=original
profile=core
dry=no
yes=no
guided=no
if [[ $# == 0 && -t 0 ]]; then guided=yes; fi
while (( $# )); do
    case $1 in
        --preset) preset=${2:?Missing preset}; shift ;;
        --profile) profile=${2:?Missing profile}; shift ;;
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
if ! grep -Eq '^[[:space:]]+JetBrains Mono SemiBold$' <<< "$fonts"; then
    fail "Install JetBrains Mono SemiBold with Font Book. See docs/installation.md."
fi
if [[ $guided == yes ]]; then
    read -r -p 'Profile (core/complete) [core] ' answer
    profile=${answer:-core}
    printf 'Presets: original, minimal, blaze, rainbow, gradient, ripple, local\n'
    read -r -p 'Preset [original] ' answer
    preset=${answer:-original}
fi
case $preset in
    original|blaze|rainbow|gradient|ripple|minimal) ;;
    local)
        local_files=(cursor_blaze_tapered cursor_smear_rainbow_original cursor_smear_gradient)
        for file in "${local_files[@]}"; do plain "$HOME/.config/ghostty/shaders/$file.glsl"; done ;;
    *) fail "Unknown preset. See --help." ;;
esac
case $profile in
    core) ;;
    complete)
        [[ $store != *"'"* && $store != *'"'* && $store != *'\'* ]] || fail "Unsupported quotes or backslashes in config path."
        safe_path "$store/state"
        check_tools
        shell_files=(shell/{zshrc,start.sh,btop.conf} greeting/{greeting.zsh,owl.flf,owl.txt,fastfetch.jsonc} scripts/dependencies.sh)
        ;;
    *) fail "Choose core or complete." ;;
esac
printf 'Profile • %s    Preset • %s\n' "$profile" "$preset"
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
    if [[ $profile == complete ]]; then
        echo 'shell-integration = zsh'
        echo 'shell-integration-features = no-cursor'
        printf "command = shell:/bin/bash --noprofile --norc '%s/%s/start.sh'\n" "$store" "$id"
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
    if [[ $profile == complete ]]; then
        for file in "${shell_files[@]}"; do
            cmp -s "$root/$file" "$store/$active/${file##*/}" || return 1
        done
        cmp -s "$root/shell/zshrc" "$store/$active/.zshrc" || return 1
        bin_paths | cmp -s - "$store/$active/bin-paths" || return 1
        for file in p10k/powerlevel10k.zsh-theme highlighting/zsh-syntax-highlighting.zsh suggestions/zsh-autosuggestions.zsh gitstatus/gitstatusd-darwin-$(uname -m); do
            [[ -s $store/$active/deps/$file ]] || return 1
        done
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
if [[ $profile == complete ]]; then
    mkdir -p "$store/state" "$release/cache"
    for file in "${shell_files[@]}"; do cp "$root/$file" "$release/"; done
    cp "$release/zshrc" "$release/.zshrc"
    bin_paths > "$release/bin-paths"
    install_plugins
fi
render_entry "$id" > "$entry"

# Validate from the destination directory so the relative import resolves.
candidate=$(mktemp "$dir/.night-owl-config.XXXXXX")
trap 'rm -f "$candidate"; rmdir "$lock" 2>/dev/null || true' EXIT
cp "$entry" "$candidate"
"$bin" +validate-config --config-file="$candidate"
check_target
mv -f "$candidate" "$target"
printf 'Installed • %s\nQuit and reopen Ghostty. Restore with ./scripts/uninstall.sh\n' "$release"
