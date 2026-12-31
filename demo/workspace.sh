#!/bin/bash
# A disposable local Git project. No remotes, inherited hooks or real authors.
set -eu
umask 077
mkdir aurora
cd aurora
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR
export GIT_AUTHOR_NAME=Aurora GIT_COMMITTER_NAME=Aurora
export GIT_AUTHOR_EMAIL=demo@example.invalid GIT_COMMITTER_EMAIL=demo@example.invalid
export GIT_AUTHOR_DATE=2025-03-01T00:00:00Z GIT_COMMITTER_DATE=2025-03-01T00:00:00Z
git init -q -b main
mkdir docs src tests themes
cat > README.md <<'MD'
# Aurora

A tiny color library for late-night builds.

## Quick start

- Run `sh src/palette.sh` to list the colors.
- Edit **themes/night.json** to try a different sky.
- Check the palette with `sh tests/check.sh`.
MD
echo '# Design notes' > docs/design.md
git add README.md docs
git commit -qm 'Outline the color library'
echo '{"sky":"#0b1220","mist":"#d6e4ff","lake":"#5ec9d6","iris":"#7e57c2"}' > themes/night.json
echo '{"sky":"#d6e4ff","mist":"#0b1220","lake":"#146fa0","iris":"#7e57c2"}' > themes/dawn.json
git add themes
git commit -qm 'Pair the dawn and night themes'
cat > src/palette.sh <<'SH'
#!/bin/sh
cd "$(dirname "$0")/.." || exit 1
tr -d '{}"' < themes/night.json | tr ',' '\n'
SH
chmod +x src/palette.sh
git add src
git commit -qm 'Print named colors from JSON'
echo 'test "$(sh src/palette.sh | wc -l)" -eq 4 && echo "All four colors present"' > tests/check.sh
git add tests
git commit -qm 'Check the palette size'
git switch -qc feature/twilight
echo 'Keep foreground text legible on dark backgrounds.' >> docs/design.md
echo '# Release notes' > CHANGELOG.md
