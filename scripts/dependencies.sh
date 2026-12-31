# Sourced by install.sh. Downloads are confined to an inactive snapshot.
check_tools() {
    local name exe
    paths=()
    for name in git fastfetch figlet eza glow btop; do
        exe=$(type -P "$name" || true)
        [[ -x $exe && $exe == /* && $exe != *$'\n'* ]] ||
            fail "Missing $name. Install Command Line Tools and run: brew install fastfetch figlet eza glow btop"
        paths+=("${exe%/*}")
    done
    if exe=$(type -P zoxide); then paths+=("${exe%/*}"); fi
    printf 'Complete downloads Powerlevel10k, gitstatusd and two Zsh plugins from GitHub.\n'
    case $(uname -m) in
        arm64|x86_64) ;;
        *) fail "No pinned Git status daemon for this CPU." ;;
    esac
}

bin_paths() {
    printf '%s\n' "${paths[@]}" | awk '!seen[$0]++'
}

fetch_archive() {
    local url=$1 expected=$2 file="$release/archive.tgz"
    /usr/bin/curl -qfsSL --proto '=https' --proto-redir '=https' --retry 2 \
        --connect-timeout 15 --max-time 120 "$url" -o "$file" || fail "Could not download $url"
    [[ $(digest "$file") == "$expected" ]] || fail "Unexpected checksum for $url"
}

plugin() {
    local name=$1 project=$2 revision=$3 checksum=$4
    fetch_archive "https://codeload.github.com/$project/tar.gz/$revision" "$checksum"
    mkdir "$release/deps/$name"
    /usr/bin/tar -xzf "$release/archive.tgz" -C "$release/deps/$name" --strip-components 1
    rm "$release/archive.tgz"
}

install_plugins() {
    local arch daemon checksum
    mkdir "$release/deps" "$release/deps/gitstatus"
    plugin p10k romkatv/powerlevel10k 9253fb1c5034410c43a0c681ff8294181c54016c \
        052e0f1e4118b7a7ea9f34bfa7e5dcd42a26b4e5b007c8244b779ed600242318
    plugin suggestions zsh-users/zsh-autosuggestions 85919cd1ffa7d2d5412f6d3fe437ebdbeeec4fc5 \
        20665e469e720e674964a66854d5534b9af78cdfd438512746ecd1ade8e819ce
    plugin highlighting zsh-users/zsh-syntax-highlighting 1d85c692615a25fe2293bdd44b34c217d5d2bf04 \
        e4a95feb737d78efa4052e23c4880e6936a3133ea58f390458fc80ea4033483e
    arch=$(uname -m)
    daemon=gitstatusd-darwin-$arch
    case $arch in
        arm64) checksum=eae979e990ca37c56ee39fadd0c3f392cbbd0c6bdfb9a603010be60d9e48910a ;;
        x86_64) checksum=9fd3913ec1b6b856ab6e08a99a2343f0e8e809eb6b62ca4b0963163656c668e6 ;;
    esac
    fetch_archive "https://github.com/romkatv/gitstatus/releases/download/v1.5.4/$daemon.tar.gz" "$checksum"
    /usr/bin/tar -xzf "$release/archive.tgz" -C "$release/deps/gitstatus" "$daemon"
    rm "$release/archive.tgz"
    [[ -x $release/deps/gitstatus/$daemon ]] || fail 'Git status daemon unavailable.'
}
