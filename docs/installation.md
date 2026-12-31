# Install or restore on macOS

## Before you start

1. Download [Ghostty](https://ghostty.org/download), move it to Applications and open it once. The scripts look for the CLI on your PATH and in the system and user Applications folders.
2. For the pictured type, download [JetBrains Mono](https://www.jetbrains.com/lp/mono/). Open the font files in Font Book and choose **Install**. This manual step makes the family available to macOS. The scripts never install fonts or change font preferences in other apps. You can proceed with Ghostty’s fallback.
3. Open a terminal and run `git --version`. If macOS offers Command Line Tools, finish that installation before cloning. The installer uses macOS Bash and standard utilities. Python is only needed for development tests.

Verified on Apple Silicon with macOS 26.7.5 and Ghostty 1.4.0. The scripts avoid architecture-specific package paths. Intel macOS is expected to work with a compatible Ghostty build and remains untested. The installer requires macOS.

## Guided setup

```sh
git clone https://github.com/roy-tirtha/ghostty-config.git
cd ghostty-config
./scripts/install.sh --dry-run
./scripts/install.sh
```

Read the printed target. **Installation replaces the entire active Ghostty file after backup.** This includes any custom command, imports, keybindings or profiles in that file. Imported files stay on disk. If you want to retain those behaviors, use the manual option below. Type a [preset name](shaders.md), pick a greeting and confirm with `y`. Pressing Return at the final question cancels. Quit and reopen Ghostty after saving your work.

The project uses the same shell you already have. The optional [greeting](customization.md) requires Zsh. Leave it off for a custom launcher or another shell.

## Explicit choices

Run from the clone. Specifying a preset skips the menu and still asks for confirmation. Every invocation is a full selection. Omitted flags mean `original` and `off`.

```sh
./scripts/install.sh --preset gradient --greeting simple --dry-run
./scripts/install.sh --preset gradient --greeting simple
```

For unattended use, add `--yes` only after reviewing the destination and accepting replacement. The same flag works with `./scripts/uninstall.sh`. No installer command uses sudo, Homebrew or a network download. An identical installation is a no-op.

## Where files go

The installer checks both the legacy `config` and current `config.ghostty` filenames in these locations.

- `~/Library/Application Support/com.mitchellh.ghostty/`
- `$XDG_CONFIG_HOME/ghostty/`, defaulting to `~/.config/ghostty/`

It uses the single existing file or creates the native macOS `config.ghostty`. Multiple files and symlinks require manual review. If you set XDG_CONFIG_HOME in your shell, check that Ghostty launched from Finder uses the same environment. See [Ghostty configuration discovery](https://ghostty.org/docs/config).

The installer creates a private `night-owl/<UTC timestamp>.<random suffix>/` snapshot beside the file. Each snapshot includes the previous file as `before` when one existed, a copy of the installed entry, the original restore reference and the assets for that install. Treat backups as private. Paths with spaces are supported. The optional launcher rejects quotes and backslashes in its path.

Ghostty validates the candidate in the destination directory before it replaces the target. The installer copies the files it needs, so moving the clone later is safe. Keep it handy for updates and recovery.

## Restore the original

```sh
./scripts/uninstall.sh --dry-run
./scripts/uninstall.sh
```

Confirm the printed restore point, then reopen Ghostty. After any number of switches, this returns to the file from **before the first install**. On a fresh setup it removes the managed file. Ghostty may later create a default template. The uninstaller checks the active file against its saved copy and verifies the original backup with SHA-256. It retains the inactive snapshots so older configurations and any files you added are safe. See [recovery](troubleshooting.md) if a check fails.

## Keep an existing config by hand

Make a dated copy of your active file first. Read [the base](../config/config.ghostty) and copy only the appearance lines you want into your existing config. For an effect, copy the desired GLSL file from [shaders](../shaders/blaze.glsl) into a new `my-effects` directory beside your config. For example, after copying Blaze, add the following two settings.

```ini
custom-shader = my-effects/blaze.glsl
custom-shader-animation = true
```

Each additional shader adds a pass. Check for earlier shader entries and imports before combining them. Use `ghostty +validate-config` and reopen the app. Restore your manual backup to undo manual changes. The uninstaller only recognizes its own installations.
