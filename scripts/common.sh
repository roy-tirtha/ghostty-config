# Shared by the installer and uninstaller. Compatible with macOS Bash 3.2.
set -euo pipefail
umask 077
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
fail() { printf 'Stopped. %s\n' "$*" >&2; exit 1; }
digest() { /usr/bin/shasum -a 256 < "$1" | cut -d ' ' -f 1; }
plain() { [[ -f $1 && ! -L $1 ]] || fail "Expected a regular file at $1"; }
safe_path() {
    local p=$1
    [[ $p == /* && $p != *$'\n'* && $p != *$'\r'* && $p != */../* ]] || fail "Unsafe path."
    while [[ $p != / && -n $p ]]; do
        [[ ! -L $p ]] || fail "Symbolic link in $p. Use the manual instructions."
        p=${p%/*}
    done
}

discover() {
    [[ $(uname -s) == Darwin && $EUID -ne 0 ]] || fail "Run on macOS as your normal user."
    [[ ${HOME:-} == /* && $HOME != / ]] || fail "Expected an absolute home directory."
    native="$HOME/Library/Application Support/com.mitchellh.ghostty"
    xdg="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty"
    local f
    target=
    for f in "$xdg/config" "$xdg/config.ghostty" "$native/config" "$native/config.ghostty"; do
        if [[ -e $f || -L $f ]]; then
            plain "$f"
            [[ -z $target || $target == "$f" ]] || fail "Multiple configs: $target and $f. Resolve these before continuing."
            target=$f
        fi
    done
    target=${target:-$native/config.ghostty}
    dir=${target%/*}
    store="$dir/night-owl"
    safe_path "$store"
    safe_path "$xdg"
    [[ ! -e $store || -d $store ]] || fail "Reserved path in use: $store"
    current=absent
    active=
    baseline=
    checksum=
    if [[ -f $target ]]; then
        current=$(digest "$target")
        local first
        first=$(head -n 1 "$target")
        if [[ $first == '# roy-tirtha/ghostty-config '* ]]; then
            active=${first##* }
            check_id "$active"
            plain "$store/$active/installed"
            cmp -s "$target" "$store/$active/installed" || fail "Managed config was edited. Save your edits and compare with $store/$active/installed."
        fi
    fi
    printf 'Ghostty configuration • %s\n' "$target"
}

check_id() {
    [[ $1 =~ ^[0-9]{8}T[0-9]{6}Z\.[a-zA-Z0-9]{6}$ ]] || fail "Invalid backup ID."
    safe_path "$store/$1"
    [[ -d $store/$1 ]] || fail "Missing backup folder: $store/$1"
}

check_target() {
    local now=absent
    if [[ -e $target || -L $target ]]; then plain "$target"; now=$(digest "$target"); fi
    [[ $current == "$now" ]] || fail "The config changed during setup. Run again."
}

lock_target() {
    mkdir -p "$dir"
    lock="$dir/.night-owl-lock"
    mkdir "$lock" || fail "Another operation may be active. Check $lock"
    trap 'rmdir "$lock" 2>/dev/null || true' EXIT
    check_target
}

# Carry the original restore point across preset switches. Never execute state.
restore_point() {
    plain "$store/$active/original"
    read -r baseline checksum < "$store/$active/original"
    check_id "$baseline"
    backup="$store/$baseline/before"
    if [[ $checksum == absent ]]; then
        [[ ! -e $backup && ! -L $backup ]] || fail "Unexpected backup file."
    else
        plain "$backup"
        [[ $(digest "$backup") == "$checksum" ]] || fail "Original backup failed verification."
    fi
}
