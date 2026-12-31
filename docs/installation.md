# Install on a new Mac

## Prerequisites for both profiles

1. Install [Ghostty](https://ghostty.org/download) in Applications. The captures use 1.4.0. Open it once. Save your work before restarting it later.
2. Download [JetBrainsMono-SemiBold.ttf from JetBrains Mono 2.304](https://raw.githubusercontent.com/JetBrains/JetBrainsMono/v2.304/fonts/ttf/JetBrainsMono-SemiBold.ttf). Double-click the file and choose **Install** in Font Book. The reference Mac had only this face installed. Avoid adding other weights for the closest match. Restart Ghostty after font changes.
3. Run `git --version` in Apple Terminal. If prompted, install the Command Line Tools and wait for them to finish. If needed, run `xcode-select --install`.
4. Clone once, or open your existing copy.

```sh
git clone https://github.com/roy-tirtha/ghostty-config.git
cd ghostty-config
```

To verify the exact font before installing, run `shasum -a 256 ~/Downloads/JetBrainsMono-SemiBold.ttf`. The expected digest is `1b3bfa1ed5665a4ce3f9feb68d2d4e40e70bf8b4b7d9a3edd418f321b4e166a0`. The installer checks the face name reported by Ghostty and stops if it is absent. Font Book registers the face for the account. No other app's selected font is changed.

## Core

Core installs the window, colors, type and cursor effects. It leaves shell selection to Ghostty. If you already customized your shell, that shell will still run its own startup files.

```sh
./scripts/install.sh --profile core --dry-run
./scripts/install.sh --profile core
```

## Complete

Install the CLI tools first. With [Homebrew](https://brew.sh/) available in this terminal, run the following command.

```sh
brew install fastfetch figlet eza glow btop
```

Zoxide is optional. Run `brew install zoxide` before installation for history-aware `cd`. Under either architecture, run `brew --prefix` to check your actual prefix. If Homebrew is newly installed, use its printed shellenv command in this terminal session. No shared startup edit is needed. Equivalent binaries on your PATH also work. Use a native terminal on Apple Silicon to avoid mixing Rosetta tools and ARM executables.

```sh
./scripts/install.sh --profile complete --dry-run
./scripts/install.sh --profile complete
```

Complete reads tool locations from PATH at installation and records their directories for launches from Finder. Reinstall after moving tools. It uses macOS Zsh, even if your normal shell is different. Your usual aliases, environment managers and private profile settings will be absent in this shell. The installer fetches three GitHub source archives and one prebuilt Git status helper after confirmation. SHA-256 checks run before unpacking. See [dependencies and versions](fidelity.md). Both arm64 and x86_64 archives were checked. Only arm64 was executed.

## Guided setup and verification

Running `./scripts/install.sh` without flags opens the same installer with a profile and preset menu. Return selects Core and Original. Review the target and type `y` to confirm. The operation **backs up and replaces the entire Ghostty configuration**, including any custom command, imports or shortcuts. Files referenced by imports remain on disk. Use `--yes` only for unattended runs after reviewing the corresponding dry run. Each invocation is a complete selection. An identical install skips replacement.

Quit and reopen Ghostty. Verify with `ghostty +validate-config`. If the CLI isn't on PATH, use `/Applications/Ghostty.app/Contents/MacOS/ghostty` in its place. With Complete, try `fastfetch-big`, `ls` and the [sample project](fidelity.md#repeat-the-workflows). If switching profiles, start a new window after restarting.

## Where files go

The installer checks both `config` and `config.ghostty` in these locations.

- `~/Library/Application Support/com.mitchellh.ghostty/`
- `$XDG_CONFIG_HOME/ghostty/`, defaulting to `~/.config/ghostty/`

It uses the single existing file or creates the native macOS `config.ghostty`. Multiple files and symlinks require manual review. If you set XDG_CONFIG_HOME, check that Finder and your installer shell see the same location. See [Ghostty configuration discovery](https://ghostty.org/docs/config).

Each private `night-owl/<UTC timestamp>.<suffix>/` snapshot beside the target contains the previous entry as `before` when present, restore metadata, the new entry and its assets. Complete also keeps local history and completion data in `night-owl/state/` and prompt caches inside its release. Protect these like shell history. The installer validates the candidate from the destination directory before replacing the entry. Spaces work. Complete rejects quotes and backslashes in the installation path.

## Restore the original

```sh
./scripts/uninstall.sh --dry-run
./scripts/uninstall.sh
```

Confirm and restart Ghostty. After any number of switches, this returns to the file from **before the first install**. If none existed, it removes the managed file. Ghostty may subsequently create a default template. The uninstaller verifies the active entry and the original backup. It keeps inactive snapshots, local history, downloaded plugins, fonts and CLI packages. Review those separately before deleting anything. See [troubleshooting](troubleshooting.md) for edited entries or failed checks.

## Keep an existing config by hand

Back it up. Copy selected appearance settings from [the base](../config/config.ghostty) into the existing file. For example, copy [Blaze](../shaders/blaze.glsl) into a new `my-effects` directory beside the configuration and add these settings.

```ini
custom-shader = my-effects/blaze.glsl
custom-shader-animation = true
```

Each shader adds a pass. Review earlier imports first. Verify with `ghostty +validate-config`. Restore your own backup to undo a manual installation.
