# Troubleshooting

**Ghostty will not open or the screen is blank.** Open Apple Terminal, return to your clone and run `./scripts/uninstall.sh --dry-run`. Check the path, then run `./scripts/uninstall.sh`. To retry without shaders use `./scripts/install.sh --preset minimal`.

**The CLI is missing.** With the standard application location, use these commands.

```sh
/Applications/Ghostty.app/Contents/MacOS/ghostty +version
/Applications/Ghostty.app/Contents/MacOS/ghostty +validate-config
```

**Settings look unchanged.** Quit Ghostty fully after saving work, then reopen it. Opacity changes can require a restart. Native fullscreen can hide transparency. Compare the install path with Ghostty’s Settings file and inspect `ghostty +show-config` locally. Avoid posting the full output because it may contain private values.

**Multiple files or symbolic links.** Ghostty can read multiple files, including legacy names. The installer declines to choose between them or follow links. Back up each file and use the [manual instructions](installation.md) if another dotfile manager owns your configuration.

**The managed config was edited.** Keep a separate copy of your edits. The first line records the active snapshot ID. Compare the file with `night-owl/<ID>/installed` beside it. To resume automatic restore, first save your changes elsewhere and return the managed file to that exact saved copy. If the original checksum fails, keep all snapshots and recover from a trusted backup. The first field of `night-owl/<ID>/original` names the initial snapshot. Its `before` file contains the pre-install configuration unless the second field says `absent`.

**A previous install was interrupted.** Check for another running setup process. Only after it has stopped, use `rmdir` on the exact empty `.night-owl-lock` directory named in the error. Recheck the dry run. Incomplete snapshots stay private and inactive.

**The font differs.** Check `ghostty +list-fonts --family="JetBrains Mono"`. Install missing faces in Font Book and restart Ghostty. The captures use SemiBold. The greeting needs no icon font.

**The banner is missing or repeats.** The default is off. Enable it with `--greeting banner` on Zsh. A small pane gets a short greeting. A shell profile that clears the screen can erase it. If you already run Fastfetch or another greeting, select `--greeting off` to avoid doubling up. Never source the launcher from a profile.

**The cursor moves without a trail.** Check the [preset and rendering guide](shaders.md). With the default macOS shortcuts, Command-Shift-Comma reloads configuration and Command-D splits right. Changing a launch command requires a new surface.
