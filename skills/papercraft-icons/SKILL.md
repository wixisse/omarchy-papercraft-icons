---
name: papercraft-icons
description: Author or fix app icons in Omarchy's Papercraft design language — 512×512 SVG templates with hard offset shadows and theme color roles — and install them in the Omarchy icon overlay (~/.config/omarchy/icons/papercraft). Use when asked to create, draw, redraw, recolor, add, or fix an icon for an installed app on Omarchy, to make a custom icon follow the theme, to add or tweak a Papercraft icon, or to work with Omarchy icon templates and icon roles.
license: MIT
---

# Papercraft icons

Papercraft is Omarchy's default app icon set: flat, rounded, hard-shadowed SVG icons drawn in the active theme's colors. This skill covers authoring, previewing, installing, and verifying custom icons that layer over it.

## How Omarchy icons work

An icon is an SVG named after the `Icon=` key of the app's `.desktop` file. There are two kinds:

- **`<icon-name>.svg.tpl`** — a template with `{{ role }}` placeholders. `omarchy-theme-set-icons` substitutes theme colors and redraws it on every theme switch. Use this for anything that should follow the theme.
- **`<icon-name>.svg`** — a static SVG copied as-is. Use only for marks whose brand colors are pinned on purpose (Figma's multicolor, Discord Phoenix's orange-red, a fixed build color). Write it with literal colors and no `{{ }}`.

Where things live:

| Path | Role |
|---|---|
| `~/.config/omarchy/icons/<set>/` | user overlay; for the default set, `~/.config/omarchy/icons/papercraft/` |
| `/usr/share/omarchy/icons/papercraft/` | stock Papercraft set (read-only; 180+ examples) |
| `~/.local/state/omarchy/current/icons/<name>.svg` | rendered output for the active theme |
| `~/.local/share/icons/hicolor/scalable/apps/<name>.svg` | symlink to the rendered icon that desktops and launchers find |

The engine merges `/usr/share/omarchy/icons/papercraft/` then `~/.config/omarchy/icons/papercraft/`; a same-named file in the overlay replaces the stock icon, and every other stock icon remains. Never install rendered SVG text under a `.svg.tpl` name: the placeholders must exist in the overlay file or the icon silently stops following the theme.

The active set must be Papercraft (`omarchy-icons-current`). After changing any icon file, run `omarchy-theme-set-icons`.

## Design language

### Canvas and header

- Root: `<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">`.
- Open with `<title>App Name</title>` and a one-sentence `<desc>` in the house voice: concrete and plain — "X's mark ... in the main color, with a hard shadow", "A ... seen from the front: ...". Mention the hard shadow.
- Comment each visual piece with a short `<!-- -->`: "The window; one hard shadow, as Hype's slides.", "The logo's own drawing, on its 24 unit square.", "Its silhouette, as one hard shadow, as Hype's slides."
- Wrap the artwork in `<g transform="translate(256 256) scale(1.2) translate(-256 -256)">`. Draw on the 512 canvas as if at 1:1; the 1.2 zoom makes the icon fill its slot. Keep important edges inside roughly x,y = 64..448 (the visible frame is ~43..469; rounded masks can clip near the edge). Shadows shift content downward, so leave room at the bottom.

### Hard shadows — no blur

- Every main piece gets a duplicate silhouette painted `fill="{{ icon_shadow }}"` and shifted with `transform="translate(0 8)"` (10 for discs, 6–8 for small pieces), placed before the piece itself.
- For logo glyphs defined as a path, use the same duplicate-but-shifted technique inside the glyph's own scale: `<use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 0.6)"/>` then `<use href="#logo" fill="url(#main)"/>`, where `0.6` in the 24-unit grid is ~8px at 1.2 zoom.
- No `filter`, blur, or drop-shadow. Only offset silhouettes.

### Shapes and scale

- Flat rounded geometry, no textures: rounded-square tiles (360×360 at x=76, y=76, `rx` 48 or 56), terminal windows (360×328 at x=76, y=92, `rx` 22), discs (`r` 168), rounded rectangles `rx` 14–22 for insets.
- Use thick strokes with `stroke-linejoin="round"` (and `stroke-linecap="round"` for lines) to round triangles, pulses, and other angular marks. A triangle becomes rounded by combining fill and the same color as a thick stroke: a play triangle `d="M146 152L372 256L146 360Z"` with `stroke-width="96"` and `stroke-linejoin="round"`.
- Dark tiles and windows get a 3px outline: `fill="{{ icon_body }}" stroke="{{ icon_edge }}" stroke-width="3"`.
- Must read at 32px, 64px, and 256px. No hairlines, no tiny text, no small cutouts; check all three sizes.

### Color: roles, not hex

Templates accept `{{ role }}`. Prefer the `icon_*` roles so icons recolor and adapt between dark and light themes:

| token | meaning | typical use |
|---|---|---|
| `icon_main` | theme accent (primary) | main fill, gradient start |
| `icon_main_end` | gradient end (main mixed toward paper) | gradient end |
| `icon_paper` | paper / light tone (flips for light themes) | "white" insets, pale plays, paper sheets, plane |
| `icon_body` | body / dark tone (flips for light themes) | dark tiles, windows, painted cutouts |
| `icon_edge` | subtle edge color | 3px strokes on dark tiles and windows |
| `icon_shadow` | darkest neutral | hard shadows, deepest contrast |
| `icon_ink` | muted secondary ink | secondary lines and details |
| `icon_mark` | contrasting accent (violet, amber, or another vivid hue) | prompt highlights, key handles, accent details |
| `icon_contrast` | strongest contrast against paper | rare high-contrast accents |
| `icon_red`, `icon_orange` | the theme's red and orange | theme-aware warm accents |

- The default gradient used across the stock set:

  ```xml
  <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
    <stop stop-color="{{ icon_main }}"/>
    <stop offset="1" stop-color="{{ icon_main_end }}"/>
  </linearGradient>
  ```

- Raw theme palette keys are also replaced in templates: `{{ red }}`, `{{ orange }}`, `{{ bright_yellow }}`, `{{ accent }}`, `{{ blue }}`, and so on (`omarchy-theme-color --all` lists them). Stock icons stick to `icon_*`; use a raw key only for a deliberate accent of another hue (e.g. the browser's yellow equator band). Raw keys do not carry the light/dark neutral logic of the roles, and their hues change per theme.
- Roles are computed by `omarchy-theme-color --all | omarchy-theme-icon-palette`; a theme can override any icon role in its `colors.toml`. Never assume `icon_main` is blue: it is the theme accent (coral in Ristretto, blue in Tokyo Night, ...).
- `{{ mix a b 50% }}` (also `mix_strip`, `mix_rgb`) exists, but the roles already cover the set; stay with plain roles unless a specific blend is needed.

**Cutouts in Papercraft are painted, not masked.** A dark hole in a colored body is the body color painted on top: `{{ icon_body }}` for a hole to the dark body (ZapFast's bolt, Montop's pulse, Nuvio's inner play), `{{ icon_paper }}` for pale insets (Stremio's and Nuvio's play heart, Telegram's plane), and `{{ icon_mark }}` for a colored prompt showing through a dark tile (Herdr's ram, Ghostty's ghost). For true transparency (eyes that must show the wallpaper) use a path with `fill-rule="evenodd"` or holes already wound into the silhouette, as static `com.discord.libdiscord.svg` does.

### Pinning literal colors

Only pin literal hex when the user chooses brand fidelity or a fixed build color over theming. Then:

- Ship the icon as a static `.svg` (no placeholders) with literal colors in `<defs>`/`fill`, and say that it will not recolor with the theme.
- Never leave literal hex in a `.svg.tpl` where a role belongs.
- If only part of an icon is fixed (OpenCode Dev's blue logo gradient) while the frame is themed (window `icon_body`, `icon_edge`, `icon_shadow`), keep it a `.svg.tpl` and pin only that part; describe the exception in the `<desc>`.

### Logo grids

Brand logos often arrive as one path on a 24×24 grid (or another small viewBox). Keep the path verbatim in `<defs>` as `<path id="logo" d="..."/>` and place it with a transform instead of hand-redrawing:

- Centered at a known size: `<g transform="translate(256 256) scale(15) translate(-12 -12)">` (scale = target width / 24; scale 15 gives ~360px wide).
- Or absolute placement: `<g transform="translate(88 88) scale(14)">`.
- Draw the shadow with the same path shifted inside the same group (grid units, e.g. `translate(0 .6)`), then the colored path on top.
- Simple custom marks drawn in 512-space (bubbles, pulses, plays) can use plain `<path>`/`<rect>` with a `translate(0 8)` shadow duplicate instead of a logo grid.
- When giving a path a thick rounded stroke, set both `fill` and `stroke` to the same paint (`url(#main)` or a role); the stroke's own shadow needs the same `stroke` and `fill` in `icon_shadow`.

### Archetypes

1. **Dark tile or window + themed mark** — `icon_body` rounded tile/window with `icon_edge` 3px border and hard shadow; the mark in gradient `main` or `icon_paper` on top. (OpenCode Rune/Dev, Telegram, Ghostty, Herdr)
2. **Colored main-gradient shape + dark cutout mark** — colored silhouette in `url(#main)` with shadow, inner mark painted `icon_body` as if cut out. (ZapFast bubble + bolt, Montop tile + pulse, Nuvio outer play + inner dark play + pale heart)
3. **Logo glyph alone** — brand path on its own grid, shadow duplicate + `url(#main)` fill. (stock OpenCode, Claude, 1Password, YouTube)
4. **Brand emblem rebuilt with layered roles** — e.g. Stremio's rounded diamond in `url(#main)` + `icon_paper` play; Nuvio's layered play in `icon_main` / `icon_body` / `icon_paper`.

## Workflow: add an icon for an app

### 1. Find the icon name and the original art

Find the desktop entry and read its `Icon=` key. The overlay filename must be exactly `<Icon=>.svg.tpl` or `<Icon=>.svg` — it is case-sensitive and often a reverse-DNS id, not the app's display name:

```sh
grep -rlin 'app-name' ~/.local/share/applications /usr/share/applications 2>/dev/null
for f in <entries>; do grep -E '^(Name|Exec|Icon|StartupWMClass)=' "$f"; done
```

Look at the original icon so the silhouette stays recognizable:

```sh
find /usr/share/icons ~/.local/share/icons /opt /usr/share/applications -iname '*<name>*' 2>/dev/null | head -30
# PNG original → preview copy
magick original.png -resize 256x256 /tmp/opencode/iconview/orig-256.png
# SVG original → preview copy
rsvg-convert -w 256 -h 256 original.svg -o /tmp/opencode/iconview/orig-256.png
```

View the preview with your image-viewing tool. Keep the original's silhouette and distinctive features; don't invent a different logo. If the original is a raster PNG with no vector, rebuild it as clean rounded geometry rather than embedding the bitmap.

### 2. Design and preview in the current theme

Keep scratch files in `/tmp/opencode/iconview` (never the home root). Build the template with `{{ role }}` placeholders and preview it with the bundled script (next to this `SKILL.md`, installed at `~/.config/opencode/skills/papercraft-icons/scripts/preview.py`). It reads the current theme's icon roles and renders resolved SVGs at the three test sizes:

```sh
python3 ~/.config/opencode/skills/papercraft-icons/scripts/preview.py \
  /tmp/opencode/iconview/my-icon.svg.tpl /tmp/opencode/iconview
# → my-icon-resolved.svg, my-icon-256.png, my-icon-64.png, my-icon-32.png
```

When trying options, write 2–4 variant templates (`a`, `b`, `c`), render each, compose a contact sheet on the theme background, and view it:

```sh
bg=$(omarchy-theme-color background 2>/dev/null || echo '#2c2525')
for n in a b c; do
  python3 ~/.config/opencode/skills/papercraft-icons/scripts/preview.py \
    /tmp/opencode/iconview/v-$n.svg.tpl /tmp/opencode/iconview >/dev/null
  magick /tmp/opencode/iconview/v-$n-256.png -background "$bg" -gravity center -extent 240x240 /tmp/opencode/iconview/l-$n.png
  magick /tmp/opencode/iconview/v-$n-64.png -background "$bg" -gravity center -extent 80x80 /tmp/opencode/iconview/s-$n.png
done
magick /tmp/opencode/iconview/l-a.png /tmp/opencode/iconview/l-b.png /tmp/opencode/iconview/l-c.png +append /tmp/opencode/iconview/row.png
magick /tmp/opencode/iconview/s-a.png /tmp/opencode/iconview/s-b.png /tmp/opencode/iconview/s-c.png +append /tmp/opencode/iconview/small.png
```

Inspect `row.png` and `small.png` visually. Reject anything unreadable at 32/64px, muddy at 256px, or off-brand. For simple changes one variant is enough.

### 3. Install into the overlay

```sh
install -m644 /tmp/opencode/iconview/my-icon.svg.tpl \
  ~/.config/omarchy/icons/papercraft/<icon-name>.svg.tpl
omarchy-theme-set-icons
```

For a static brand icon, copy the final `.svg` (no placeholders) to `~/.config/omarchy/icons/papercraft/<icon-name>.svg` instead.

Verify the install:

```sh
ls -la ~/.config/omarchy/icons/papercraft/<icon-name>.*
grep -c '{{' ~/.config/omarchy/icons/papercraft/<icon-name>.svg.tpl   # > 0: template intact
grep -c '{{' ~/.local/state/omarchy/current/icons/<icon-name>.svg      # 0: drawn icon
ls -la ~/.local/share/icons/hicolor/scalable/apps/<icon-name>.svg      # symlink to the drawn icon
rsvg-convert -w 256 -h 256 ~/.local/state/omarchy/current/icons/<icon-name>.svg -o /tmp/opencode/iconview/check.png
```

If the hicolor link was not created, check whether a real (non-symlink) file of that name already exists there: the engine intentionally keeps a user's own icon. Also check the icon name against `Icon=` and that the active set is Papercraft (`omarchy-icons-current`).

### 4. Verify live in the launcher

The launcher caches icons in memory; `omarchy-theme-set-icons` bumps `icons.revision` to refresh it. Screenshot the app entry:

```sh
cd /tmp/opencode/iconview
omarchy-shell shell toggle omarchy.menu '{"menu":"apps"}' >/dev/null 2>&1; sleep 1.2
wtype opencode; sleep 1.2
grim live.png
wtype -k Escape; sleep 0.4
omarchy-shell shell toggle omarchy.menu '{"menu":"apps"}' >/dev/null 2>&1; sleep 0.3
magick live.png -crop 1100x340+300+200 +repage live-crop.png
```

Open `live-crop.png` with your image tool and confirm the new icon appears. Crop coordinates assume a 1920×1080-ish layout; adjust if the entry is elsewhere in the frame.

### 5. Verify theming

Templates recolor automatically on theme switches. To check, switch theme through Omarchy (`omarchy-theme-set <theme>`) only with the user's go-ahead, then compare the resolved icon:

```sh
grep -o 'stop-color="#[0-9a-fA-F]*"' ~/.local/state/omarchy/current/icons/<icon-name>.svg | head -4
```

and re-check the launcher screenshot. Static `.svg` icons stay identical by design.

## Pitfalls

- **Rendered SVG saved as `.svg.tpl`** — the most common bug: theming silently stops because placeholders were already substituted. Always keep `{{ }}` in `.svg.tpl`; after installing, run `grep -c '{{'` on the overlay file.
- **Wrong filename** — must equal the `.desktop`'s `Icon=` exactly, not `Name=`: `com.discord.libdiscord` (not `discord-phoenix`), `figma-linux-next`, `com.stremio.Stremio`, `opencode-dev`.
- **Blur or filters** — not Papercraft; use hard offset shadow silhouettes.
- **Too much detail** — the 1.2 zoom leaves ~427 visible units; anything under ~12 units vanishes at 32px.
- **Raw white or black** — breaks light themes and ignores the palette. Use `icon_paper`, `icon_body`, `icon_shadow`, etc.; literal colors only in intentionally static icons.
- **Assuming `icon_main` is one color** — it is the theme accent (coral in Ristretto, blue in Tokyo Night, ...). The raw key `blue` is not reliable either across themes; roles are the contract.
- **Painted cutout over a colored shape** reads as a dark hole (the Papercraft convention) because it is `icon_body`, not transparency. For true transparency (eyes over the wallpaper) use an even-odd silhouette, as the static Discord icon does.
- **Scratch files in `$HOME`** — keep previews and resolved SVGs in `/tmp/opencode/iconview`.
- **Launcher looks stale** — rerun `omarchy-theme-set-icons`; it rewrites `icons.revision` and the shell redraws.
- **Light themes** — roles flip neutrals automatically for light themes; test mentally or visually with roles only, never with fixed dark/light hex in a template.

## Bundled files and examples

- `scripts/preview.py` — resolves a template with the current theme's icon roles and renders 256/64/32px previews (also handles `{{ mix ... }}`).
- Stock examples for style: `/usr/share/omarchy/icons/papercraft/` — start with `herdr`, `hype`, `folio`, `com.mitchellh.ghostty`, `ai.opencode`, `youtube`, `claude-desktop`, `1password`, `mpv`, and `google-chrome`.
- Custom examples from the omarchy-papercraft-icons repo (also in `~/.config/omarchy/icons/papercraft/`):
  - templates: `opencode-rune.svg.tpl`, `opencode-dev.svg.tpl`, `omarchy-browser.svg.tpl`, `montop.svg.tpl`, `zapfast.svg.tpl`, `telegram.svg.tpl`, `nuvio.svg.tpl`, `com.stremio.Stremio.svg.tpl`
  - static: `com.discord.libdiscord.svg`, `figma-linux-next.svg`