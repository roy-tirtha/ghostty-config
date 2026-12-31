# Credits and boundaries

[Ghostty](https://github.com/ghostty-org/ghostty) supplies the renderer, the Night Owl palette and the optional shell integration. The configuration requests [JetBrains Mono](https://www.jetbrains.com/lp/mono/) by family name. Obtain the app and fonts from their publishers. No theme files, fonts, application code or integration scripts are vendored here.

The four GLSL files in this repository are original implementations under the [MIT license](LICENSE). They use Ghostty’s documented cursor uniforms. The preset named Original refers to the order of effects, not the source of the shaders.

All 42 shaders in the reference setup matched files in [thamarnan/ghostty-shaders at 5510dc1](https://github.com/thamarnan/ghostty-shaders/tree/5510dc18c437822a854af68f2ca96594654201a8/shaders). That collection has no clear distribution grant at that revision. A matching collection does not establish original authorship or copyright ownership. None of its files are included. The local stack uses the following filenames if independently supplied:

- `cursor_blaze_tapered.glsl` and `cursor_smear_rainbow_original.glsl` reference [Inigo Quilez’s distance functions](https://iquilezles.org/articles/distfunctions2d/). Their headers do not establish an author or license for the complete shaders.
- `cursor_smear_gradient.glsl` credits [PremModhaOfficial](https://github.com/PremModhaOfficial). Its header does not grant redistribution rights.

The greeting uses original ASCII lettering. No private images, Fastfetch profiles, FIGlet fonts or third-party prompt definitions are included.
