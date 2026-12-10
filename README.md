<div align="center">

<img src="./assets/logo.png" width="96" alt="Draculinho" />

# Draculinho

Dracula, a few shades darker. Made for ligature fonts and italics.

[![VS Code](https://img.shields.io/visual-studio-marketplace/v/eduardoborges.draculinho?style=flat-square&label=VS%20Code&colorA=1E1F29&colorB=BD93F9)](https://marketplace.visualstudio.com/items?itemName=eduardoborges.draculinho)
[![Open VSX](https://img.shields.io/open-vsx/v/eduardoborges/draculinho?style=flat-square&label=Open%20VSX&colorA=1E1F29&colorB=FF79C6)](https://open-vsx.org/extension/eduardoborges/draculinho)
[![Site](https://img.shields.io/badge/site-draculinho.eduardoborges.dev-BD93F9?style=flat-square&colorA=1E1F29)](https://draculinho.eduardoborges.dev)
[![License](https://img.shields.io/github/license/eduardoborges/draculinho?style=flat-square&colorA=1E1F29&colorB=3dcf62)](./LICENSE.md)

<br />

<img src="./assets/preview-tsx.png" width="860" alt="TypeScript and JSX in Draculinho" />

</div>

## One palette, every app

| App | Install |
|---|---|
| VS Code, Cursor, VSCodium | Search for **Draculinho** in the extensions panel, or [`ext install eduardoborges.draculinho`](https://marketplace.visualstudio.com/items?itemName=eduardoborges.draculinho) |
| Zed | `sh install.sh zed` |
| Ghostty | `sh install.sh ghostty` |
| Rex | `sh install.sh rex` |
| Herdr | `sh install.sh herdr` |
| Claude Code | `sh install.sh claude-code` |
| Grok Build | `sh install.sh grok`, on top of the Ghostty theme |
| Chrome | `sh install.sh chrome`, then load it unpacked |
| OpenCode | `sh install.sh opencode` |
| lazygit, lazydocker | `sh install.sh lazygit lazydocker` |
| Xcode | `sh install.sh xcode` |
| Android Studio, JetBrains IDEs | `sh install.sh android-studio` |
| Slack | `sh install.sh slack`, then paste |
| Luvus | `sh install.sh luvus` |
| btop | `sh install.sh btop` |
| druk | `sh install.sh druk` |
| Spotifast | `sh install.sh spotifast` |
| Wallpaper (macOS) | `sh install.sh wallpaper` |

The script copies each theme into place and points the app's config at it. Run it with no arguments for a menu, name the apps you want, or pass `all`:

```sh
curl -fsSL https://raw.githubusercontent.com/eduardoborges/draculinho/main/install.sh | sh
```

<details>
<summary>Manual steps, per app</summary>

**Zed.** Copy [`themes/zed/draculinho.json`](./themes/zed/draculinho.json) to `~/.config/zed/themes/` and set `"theme": { "mode": "dark", "dark": "Draculinho" }` in your settings.

**Ghostty.** Copy [`themes/ghostty/draculinho`](./themes/ghostty/draculinho) to `~/.config/ghostty/themes/`, add `theme = draculinho` to your config and reload (cmd+shift+, on macOS).

**Rex.** Rex builds its interface colors from the terminal theme, and its accent comes from the cursor, so this theme draws the cursor in purple. It also sets `palette-generate`, so colors 16 to 255 follow the palette. In Rex, open Settings > Themes > Import Theme and pick [`themes/rex/Draculinho`](./themes/rex/Draculinho). Rex names the theme after the file, so keep the file name. Leave Use extended theme palette on in Settings > Themes, or Rex uses xterm's colors for 16 to 255.

**Herdr.** Herdr has no theme files, only overrides on top of a built-in theme. Paste the contents of [`themes/herdr/draculinho.toml`](./themes/herdr/draculinho.toml) into `~/.config/herdr/config.toml` and run `herdr server reload-config`.

**Claude Code.** Copy [`themes/claude-code/draculinho.json`](./themes/claude-code/draculinho.json) to `~/.claude/themes/` and pick Draculinho in `/theme`, or set `"theme": "custom:draculinho"` in `~/.claude/settings.json`.

**Grok Build.** Grok can't load custom themes. Its `terminal` theme takes every color from the terminal instead, so run it in Ghostty with the Draculinho theme. Merge [`themes/grok/config.toml`](./themes/grok/config.toml) into `~/.grok/config.toml`. Keep the `terminal_theme` flag until the theme finishes rolling out, since Grok ignores `theme = "terminal"` without it.

**Chrome.** Chrome only takes themes from the Web Store or as an unpacked extension. Open `chrome://extensions`, turn on Developer mode, click Load unpacked and pick the [`themes/chrome`](./themes/chrome) folder.

**OpenCode.** Copy [`themes/opencode/draculinho.json`](./themes/opencode/draculinho.json) to `~/.config/opencode/themes/` and set `"theme": "draculinho"` in `opencode.json`.

**lazygit and lazydocker.** Merge [`themes/lazygit/config.yml`](./themes/lazygit/config.yml) or [`themes/lazydocker/config.yml`](./themes/lazydocker/config.yml) into the app's `config.yml` (on macOS under `~/Library/Application Support/<app>/`).

**Xcode.** Copy [`themes/xcode/Draculinho.xccolortheme`](./themes/xcode/Draculinho.xccolortheme) to `~/Library/Developer/Xcode/UserData/FontAndColorThemes/` and pick it in Settings > Themes. The fonts point to Dank Mono, so change them there if you use another one.

**btop.** Copy [`themes/btop/draculinho.theme`](./themes/btop/draculinho.theme) to `~/.config/btop/themes/` and set `color_theme = "draculinho"` in `btop.conf`, or pick it with `Esc > Options`.

**druk.** Copy [`themes/druk/extension.json`](./themes/druk/extension.json) to `~/.config/druk/extensions/draculinho/`, press r in the extensions panel and pick Draculinho.

**Spotifast.** Copy [`themes/spotifast/Draculinho.json`](./themes/spotifast/Draculinho.json) to the `themes` folder next to Spotifast's `settings.json` (`~/Library/Application Support/me.paolino.spotifast/themes/` on macOS, `~/.config/spotifast/themes/` on Linux), run `spotifast reload-themes` and pick Draculinho in Settings > Appearance > Theme.

**Luvus.** Run `luvus theme install themes/luvus/draculinho.toml --yes`, then `luvus theme use draculinho`. Without the CLI, copy the file to `~/.luvus/themes/`.

**Android Studio and other JetBrains IDEs.** Import [`themes/jetbrains/Draculinho.icls`](./themes/jetbrains/Draculinho.icls) in Settings > Editor > Color Scheme. It is a color scheme only, not a UI theme.

**Slack.** Preferences > Themes > Custom theme, paste the line in [`themes/slack/draculinho.txt`](./themes/slack/draculinho.txt).

</details>

## Palette

<img src="./assets/palette.png" alt="Draculinho palette" />

Draculinho keeps Dracula's hues and drops the background from `#282A36` to `#1E1F29`. Green, cyan and yellow are pulled back a notch so they don't glow against the darker ground, and comments sit at `#7A86AD`, dim enough to read past. Keywords, storage types and `this` are italic, which is where a font with a real italic earns its place.

## Terminal

<div align="center">
<img src="./assets/preview-terminal.png" width="760" alt="Ghostty running Draculinho" />
</div>

Ghostty and Zed's terminal share the same sixteen ANSI colors. Rex uses them too, with a purple accent. Herdr gets `[theme.custom]` overrides on its built-in Dracula. Claude Code gets the palette across the prompt, diffs and status colors, with the working spinner in orange. Grok Build reads them straight from the terminal.

## CSS

<div align="center">
<img src="./assets/preview-css.png" width="700" alt="CSS in Draculinho" />
</div>

## Wallpaper

<div align="center">
<img src="./themes/wallpaper/dots.png" width="280" alt="Dots wallpaper" />
<img src="./themes/wallpaper/crosses.png" width="280" alt="Crosses wallpaper" />
<img src="./themes/wallpaper/rings.png" width="280" alt="Rings wallpaper" />
</div>

Three wallpapers at 5120x3200 in [`themes/wallpaper`](./themes/wallpaper): dots, crosses and rings. Each PNG is rendered from the SVG next to it. Edit the SVG to change a color or move the bat, then run `rsvg-convert -w 5120 -h 3200 dots.svg -o dots.png`.

On macOS, `sh install.sh wallpaper` sets dots on every Space. Pass `WALLPAPER=crosses` or `WALLPAPER=rings` for the others.

## Fonts

The previews use [Dank Mono](https://philpl.gumroad.com/l/dank-mono). [JetBrains Mono](https://www.jetbrains.com/lp/mono/), [Fira Code](https://github.com/tonsky/FiraCode) and [Cascadia Code](https://github.com/microsoft/cascadia-code) also have proper italics. In VS Code, turn ligatures on and, if you like, italic comments too:

```json
{
  "editor.fontLigatures": true,
  "editor.tokenColorCustomizations": {
    "[Draculinho]": {
      "textMateRules": [{ "scope": "comment", "settings": { "fontStyle": "italic" } }]
    }
  }
}
```

## Development

Colors live in `palette.json`. Each port has a template in `templates/<app>/` that marks palette colors as `{{name}}`, and `node scripts/build.ts` renders it into `themes/<app>/`. Edit the template, since the build overwrites the file in `themes/`. A color that only one app uses stays hardcoded in that app's template. `python3 scripts/previews.py` regenerates the images in `assets/` with headless Chrome.

Releases come from conventional commits on `main`. `feat:` bumps the minor version, `fix:` the patch. Each GitHub release carries the VSIX and one zip per app, built by `pnpm run build`. CI then publishes to the VS Code Marketplace and Open VSX. The Chrome Web Store job runs once its credentials are set.

## License

[MIT](./LICENSE.md). Based on the [Dracula Theme](https://github.com/dracula/dracula-theme) by Zeno Rocha.
