# Troubleshooting

**Ghostty will not open or the screen is blank.** Open Apple Terminal, return to your clone and run `./scripts/uninstall.sh --dry-run`. Check the path, then run `./scripts/uninstall.sh`. To retry without shaders, pass your active profile (`--profile core` or `--profile complete`) with `--preset minimal`, e.g. `./scripts/install.sh --profile complete --preset minimal` (omitting `--profile` defaults to `core`).

**The CLI is missing.** With the standard application location, use these commands.

```sh
/Applications/Ghostty.app/Contents/MacOS/ghostty +version
/Applications/Ghostty.app/Contents/MacOS/ghostty +validate-config
```

**Settings look unchanged.** Quit Ghostty fully after saving work, then reopen it. Opacity changes can require a restart. Native fullscreen can hide transparency. Compare the install path with Ghostty’s Settings file and inspect `ghostty +show-config` locally. Avoid posting the full output because it may contain private values.

**Multiple files or symbolic links.** Ghostty can read multiple files, including legacy names. The installer declines to choose between them or follow links. Back up each file and use the [manual instructions](installation.md) if another dotfile manager owns your configuration.

**The managed config was edited.** Keep a separate copy of your edits. The first line records the active snapshot ID. Compare the file with `night-owl/<ID>/installed` beside it. To resume automatic restore, first save your changes elsewhere and return the managed file to that exact saved copy. If the original checksum fails, keep all snapshots and recover from a trusted backup. The first field of `night-owl/<ID>/original` names the initial snapshot. Its `before` file contains the pre-install configuration unless the second field says `absent`.

**A previous install was interrupted.** Check for another running setup process. Only after it has stopped, use `rmdir` on the exact empty `.night-owl-lock` directory named in the error. Recheck the dry run. Incomplete snapshots stay private and inactive.

**The font differs.** Run `ghostty +list-fonts --family="JetBrains Mono"`. The exact face is JetBrains Mono SemiBold. Install the [verified version](installation.md) in Font Book, resolve duplicates and restart the app. Use current Ghostty for its built-in symbol fallback. Unexpected spacing can also come from other font faces or manual font zoom.

**The greeting is short or absent.** Check that you selected Complete. Enlarge the window and run `fastfetch-simple` or `fastfetch-big`. Compact panes deliberately omit the panel. Check `command -v fastfetch figlet eza glow btop`. If tools moved, reinstall from a terminal that can find them. The launcher avoids SSH, tmux, screen and VS Code contexts.

**A download failed.** The old entry stays active. Check GitHub access and retry. If the checksum differs, stop and review the archive against its pinned source. Never disable verification.

**The cursor moves without a trail.** See the [preset guide](shaders.md). Check focus and restart after changing a launch command. Minimal has no shader.

**My usual aliases are missing.** Complete intentionally bypasses your personal startup files. Add only the aliases you want to the [isolated shell](customization.md) or return to Core.
