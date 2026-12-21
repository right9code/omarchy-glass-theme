# Glass

![Glass theme preview](preview.png)

**A frosted cool-blue dark glass theme for [Omarchy](https://omarchy.org).**
Smoked-glass navy surfaces, icy cyan accent, translucent shell panels and
refracted-light wallpapers.

## Install

```bash
omarchy theme install https://github.com/right9code/omarchy-glass-theme
```

Omarchy clones the repo to `~/.config/omarchy/themes/glass`, applies it, and
retints the apps it knows how to theme. That includes **Chrome, Chromium, Edge
and Brave**: `chromium.theme` sets the managed browser policy to
`BrowserThemeColor: #16222e` so the browser frame matches the theme.

### Extras: Hyprland glass + Zen Browser

Omarchy never runs Lua or code from a theme installed from a git repo, and it
has no built-in Zen Browser theming. The one-time extras installer adds both:

```bash
~/.config/omarchy/themes/glass/extras/install.sh
```

It is safe to re-run and needs no root. It installs a single `theme-set` hook
(`~/.config/omarchy/hooks/theme-set.d/60-omarchy-theme-extras`) that:

- **Hyprland glass** — while `glass` is active, replaces Omarchy's generated
  `current/theme/hyprland.lua` with `extras/hyprland.lua` (icy glass borders,
  14px rounding, 4/8 gaps, 0.9/0.82 opacity, frosted blur + vibrancy, soft
  shadow, layer-blur rules for the bar, dock, menus and panels) and reloads
  Hyprland. Switching to any other theme puts Omarchy's generated file back.
- **Zen Browser** — copies `zen/zen-userChrome.css` into every opened Zen
  profile's `chrome/userChrome.css` and turns on
  `toolkit.legacyUserProfileCustomizations.stylesheets` in `user.js`. When
  another theme is selected, it restores the profile's previous look from the
  backup it took the first time.

Zen reads `userChrome.css` only at startup, so **restart Zen** after installing
or switching themes. If Zen is running, the hook shows a desktop notification.

## Uninstall

```bash
~/.config/omarchy/themes/glass/extras/uninstall.sh
omarchy theme remove glass
```

`uninstall.sh` restores Zen's previous `userChrome.css` and `user.js`, restores
Omarchy's generated Hyprland config if Glass is active, and removes the shared
hook when no other installed theme uses it. `omarchy theme remove glass` then
deletes the theme folder. Restart Zen to see its restored look.

## Contents

| Path | What it is |
| --- | --- |
| `colors.toml` | Frosted cool-blue palette — Omarchy generates terminal, btop, Helix, Neovim, VS Code, GTK/Qt, shell, keyboard and boot/login colors from it |
| `backgrounds/` | Four glass-themed wallpapers (1920×1080+) |
| `chromium.theme` | `22,34,46` — managed frame color for Chrome, Chromium, Edge and Brave |
| `shell.*.toml` | Glass shell overrides for bar, controls, launcher, lock, menu, notifications, polkit, popups and tooltip |
| `zen/zen-userChrome.css` | Zen Browser theme (frosted navy-to-cyan gradient, icy accent, cyan focus ring) |
| `extras/` | Opt-in `install.sh` / `uninstall.sh`, `hyprland.lua` glass module, and the shared `theme-set-hook` |
| `preview.png` | Theme preview |

## Palette

| Role | Hex | Role | Hex |
| --- | --- | --- | --- |
| background | `#0f161e` | accent | `#7fd4f5` |
| dark background | `#0b1017` | selection | `#223d52` |
| darker background | `#070b10` | muted | `#8fa3b5` |
| lighter background | `#1a2734` | foreground | `#e9f2f8` |
| red | `#ff8b97` | green | `#96e2b5` |
| yellow | `#f7d98c` | cyan | `#8ae3e3` |
| orange | `#ffb384` | blue | `#90b9ff` |
| magenta | `#d8a8ff` | brown | `#bda690` |

## Notes

- Omarchy drops top-level `*.lua`, terminal configs (`alacritty.toml`,
  `foot.ini`, `ghostty.conf`, `kitty.conf`) and `vscode.json` from themes
  installed out of a git repo, and regenerates them from `colors.toml`. That is
  why the glass Hyprland module lives in `extras/` and is applied by the hook
  instead of being shipped as a root `hyprland.lua`.
- Your own Hyprland overrides (for example Hyprforge or `~/.config/hypr/`)
  load after the theme module and still win where they overlap.
- Wallpapers are from [Wallhaven](https://wallhaven.cc) and remain the work of
  their authors.

## License

MIT — see [LICENSE](LICENSE).
