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

The titlebar is transparent with visible traffic lights and a window shadow. There are no custom shortcuts. The `no-cursor` integration feature keeps Ghostty’s shell integration from switching the blinking block to a bar. Applications can still request a different cursor.

## Optional Zsh greeting

![Cyan ASCII lettering in a real Ghostty window](../assets/screenshots/greeting.png)

```sh
./scripts/install.sh --preset original --greeting banner
```

Choose `simple` for a single cyan word or `off` to remove the launcher. The banner uses six cyan shades and plain ASCII. The lettering adapts to the initial terminal size. Below 42 columns or 12 rows it becomes one line. Below 8 columns or 3 rows it stays quiet. Edit the colors or lettering in [launch.sh](../greeting/launch.sh) and keep lines within 41 printable characters.

The greeting borrows the color treatment of a FIGlet and Fastfetch welcome. It needs neither tool. It reads the terminal size and prints static text, with no username, hostname, machine inventory or personal image.

## What starts when

- With greetings off, the installed file sets no command. Ghostty chooses your normal shell.
- When enabled, Ghostty’s [command setting](https://ghostty.org/docs/config/reference#command) launches the wrapper for each new window, tab or split. Explicit Zsh integration preserves the native integration even though the entry point is Bash. The wrapper hands off to your login shell. Disable the greeting before switching away from Zsh.
- The launcher checks input and output terminals, the Ghostty program marker, its integration resources and terminal type. SSH, tmux, screen and VS Code markers suppress output. A local banner can appear before you subsequently start SSH or tmux.
- Nested shells, commands in other emulators and remote machines never source this wrapper. No global startup file, prompt, shell framework or alias changes. Your existing greeting scripts may still run independently.

A program running inside Ghostty, including an SSH client, naturally uses the colors of that window. Nothing is installed on a remote host. Learn more about [Ghostty shell integration](https://ghostty.org/docs/features/shell-integration).
