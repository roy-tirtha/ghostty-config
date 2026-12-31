# Credits and boundaries

[Ghostty](https://github.com/ghostty-org/ghostty) supplies the renderer, the Night Owl palette and the optional shell integration. The configuration requests [JetBrains Mono](https://www.jetbrains.com/lp/mono/) by family name. Obtain the app and fonts from their publishers. No theme files, fonts, application code or integration scripts are vendored here.

The four GLSL files in this repository are original implementations under the [MIT license](LICENSE). They use Ghostty’s documented cursor uniforms. The preset named Original refers to the order of effects, not the source of the shaders.

All 42 shaders in the reference setup matched files in [thamarnan/ghostty-shaders at 5510dc1](https://github.com/thamarnan/ghostty-shaders/tree/5510dc18c437822a854af68f2ca96594654201a8/shaders). That collection has no clear distribution grant at that revision. A matching collection does not establish original authorship or copyright ownership. None of its files are included. The local stack uses the following filenames if independently supplied:

- `cursor_blaze_tapered.glsl` and `cursor_smear_rainbow_original.glsl` reference [Inigo Quilez’s distance functions](https://iquilezles.org/articles/distfunctions2d/). Their headers do not establish an author or license for the complete shaders.
- `cursor_smear_gradient.glsl` credits [PremModhaOfficial](https://github.com/PremModhaOfficial). Its header does not grant redistribution rights.

The greeting uses original text and block lettering. No private images or personal profiles are included.

## Complete dependencies

The installer downloads these projects separately from their publishers into the selected release. Their upstream terms apply independently of this repository's MIT license.

- [Powerlevel10k](https://github.com/romkatv/powerlevel10k/tree/9253fb1c5034410c43a0c681ff8294181c54016c) includes the MIT-licensed prompt and its own Git status integration. The separately fetched [gitstatus v1.5.4](https://github.com/romkatv/gitstatus/releases/tag/v1.5.4) daemon has its own GPL license. No upstream archive or executable is committed here.
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions/tree/85919cd1ffa7d2d5412f6d3fe437ebdbeeec4fc5) and [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting/tree/1d85c692615a25fe2293bdd44b34c217d5d2bf04) retain their LICENSE and COPYING.md files on installation.
- JetBrains Mono, the Nerd Font symbols, Ghostty, Git, Fastfetch, FIGlet, eza, Glow, btop and optional zoxide are external dependencies. The owl, its three-capital display font, sample project, Fastfetch settings and backdrop are original project materials. The local portrait, personal settings and unlicensed ANSI Shadow font are excluded. The captures document the running applications. Project licensing does not grant rights to third-party software or trademarks.
