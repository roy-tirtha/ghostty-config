# Make it yours

Edit the files **in your clone**, then rerun the installer with your chosen options. Direct edits to a managed entry cause automatic replacement and restore to stop, protecting your changes.

## Adjust the window

Open [config/config.ghostty](../config/config.ghostty). The built-in Night Owl theme provides the palette. The foreground is `#D6E4FF` on `#0B1220`. A few useful controls are listed below.

| Setting | Starting value | What to try |
| --- | --- | --- |
| `background-opacity` | `0.88` | Use `1` for a solid background |
| `background-blur` | `20` | Lower it to see more through the window |
| `font-size` | `14` | Increase for easier reading |
| `window-padding-x`, `window-padding-y` | `18`, `14` | Reduce to fit more text |
| `window-width`, `window-height` | `120`, `34` | Initial columns and rows, subject to window management |
| `cursor-style-blink` | `true` | Set to `false` for a steady block |

The titlebar is transparent with native buttons and shadow. Complete disables the shell integration's automatic bar cursor so the purple block remains visible. Apps can request another cursor.

## Greeting and prompt

Complete calls `owl_greet simple startup` in [shell/zshrc](../shell/zshrc). Change `simple` to `big` for the FIGlet heading or remove the call to suppress it. The commands `fastfetch-simple` and `fastfetch-big` remain available. Edit [the panel](../greeting/fastfetch.jsonc) to remove modules, [the owl](../greeting/owl.txt) for the block artwork, or [the greeting](../greeting/greeting.zsh) for the heading and gradient. The small display font contains only O, W and L.

To hide the clock, remove `time` from `POWERLEVEL9K_RIGHT_PROMPT_ELEMENTS`. Use the same file for Ghostty-only aliases. Reinstall with `./scripts/install.sh --profile complete`. Core does not load any of these files.

## Isolation

Ghostty launches [start.sh](../shell/start.sh) with an explicit path. It sets ZDOTDIR for a single interactive Zsh and [loads the official integration](https://ghostty.org/docs/features/shell-integration) from Ghostty's resources. The release drops ZDOTDIR from the exported environment. A nested Zsh follows your usual startup rules. System-wide Zsh files can still run. No default shell, shared startup file, other terminal preference or remote host is configured.

These profiles replace the old `--greeting` switch. Existing managed installs can upgrade with either profile and keep their original restore point.
