#!/bin/bash
source "$(dirname "$0")/common.sh" || exit 1
dry=no
yes=no
for arg in "$@"; do
    case $arg in
        --yes) yes=yes ;;
        --dry-run) dry=yes ;;
        -h|--help) echo 'Usage: ./scripts/uninstall.sh [--dry-run] [--yes]'; exit 0 ;;
        *) fail "Unknown option: $arg" ;;
    esac
done
discover
[[ -n $active ]] || fail "No verified installation found. Nothing to remove."
restore_point
if [[ $checksum == absent ]]; then
    echo 'Remove the managed config. There was no previous file.'
else
    printf 'Restore the original config from %s\n' "$backup"
fi
printf 'Keep backup snapshots in %s\n' "$store"
if [[ $dry == yes ]]; then exit 0; fi
if [[ $yes != yes ]]; then
    [[ -t 0 ]] || fail "Non-interactive restore requires --yes."
    read -r -p 'Continue? [y/N] ' answer
    [[ $answer == y || $answer == Y ]] || fail "Cancelled."
fi
lock_target
if [[ $checksum == absent ]]; then
    rm "$target"
else
    candidate=$(mktemp "$dir/.night-owl-restore.XXXXXX")
    trap 'rm -f "$candidate"; rmdir "$lock" 2>/dev/null || true' EXIT
    cp -p "$backup" "$candidate"
    [[ $(digest "$candidate") == "$checksum" ]] || fail "Restore verification failed."
    check_target
    mv -f "$candidate" "$target"
fi
echo 'Uninstalled. Quit and reopen Ghostty.'
