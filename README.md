# Omarchy Papercraft Icons

Custom app icons in **Papercraft**, Omarchy's flat, rounded, hard-shadowed icon language, plus an AI-agent skill for making more. Most icons are themed SVG templates that recolor with every Omarchy theme; a couple are deliberately static brand marks.

![Preview of the icon set](preview.png)

## Icons

| File | App | Theming |
|---|---|---|
| `opencode-rune.svg.tpl` | OpenCode (Rune) — terminal window with the OpenCode mark | Theme-aware: window from `icon_*` neutrals, mark in `{{ red }}` → `{{ orange }}` |
| `opencode-dev.svg.tpl` | OpenCode Dev — same window, fixed blue mark | Window follows the theme; mark pinned to blue (`#6aa9ff` → `#4a86f7`) |
| `omarchy-browser.svg.tpl` | Omarchy Browser — globe with an equator band | Theme-aware: `{{ red }}` → `{{ orange }}` with a `{{ bright_yellow }}` band |
| `montop.svg.tpl` | Montop — activity tile with a pulse cutout | Theme-aware: `icon_main` gradient + `icon_body` pulse |
| `zapfast.svg.tpl` | ZapFast — speech bubble with a lightning-bolt cutout | Theme-aware: `icon_main` gradient + `icon_body` bolt |
| `telegram.svg.tpl` | Telegram — tile with a paper plane | Theme-aware: `icon_body` tile, `icon_edge` border, `icon_main` gradient plane |
| `helium-browser.svg.tpl` | Helium Browser — six-bladed spark on a rounded-square tile | Theme-aware: `icon_body` tile, `icon_edge` border, `icon_main` gradient spark |
| `refect.svg.tpl` | Refect — four faders on a rounded-square tile | Theme-aware: `icon_body` tile, `icon_edge` border, `icon_main` gradient faders |
| `nuvio.svg.tpl` | Nuvio — layered play mark | Theme-aware: `icon_main` gradient, `icon_contrast` inner play, `icon_paper` heart |
| `com.stremio.Stremio.svg.tpl` | Stremio — rounded diamond with a play button | Theme-aware: `icon_main` gradient + `icon_paper` play |
| `com.discord.libdiscord.svg` | Discord Phoenix — controller face | **Static** brand orange-red (`#ff6a3d` → `#ff5f4a`), transparent eyes |
| `figma-linux-next.svg` | Figma Linux Next — multicolor Figma mark | **Static** brand colors |
| `dev.runtion.svg.tpl` | Runtion — N cube like Notion's, in red | Theme-aware: `icon_red` shaded toward `icon_contrast` |

Theme-aware icons are `.svg.tpl` templates: Omarchy draws them on every theme change from the theme's icon roles (`icon_main`, `icon_main_end`, `icon_paper`, `icon_body`, `icon_edge`, `icon_shadow`, ...). The two static icons are intentional: brand colors that should not be tinted. OpenCode Dev keeps its blue mark by request while its frame still follows the theme.

## Install

### As an Omarchy icon set (recommended; overlays stock Papercraft)

```sh
omarchy icons install https://github.com/wixisse/omarchy-papercraft-icons.git
```

This clones the repo to `~/.config/omarchy/icons/papercraft`, overlays these icons on top of the stock Papercraft set, selects Papercraft, and redraws the icons in the current theme. Update later with `omarchy icons update`.

> If you already have a hand-written `~/.config/omarchy/icons/papercraft` directory, Omarchy refuses to overwrite it. Use the manual install below instead, or move the directory aside first.

### Manual overlay install

```sh
git clone https://github.com/wixisse/omarchy-papercraft-icons.git
cd omarchy-papercraft-icons
./install.sh            # copies the icons into ~/.config/omarchy/icons/papercraft and redraws
./install.sh --skill    # also installs the Papercraft icon skill for AI agents
```

`./install.sh` copies every top-level `*.svg` and `*.svg.tpl` into `~/.config/omarchy/icons/papercraft/` and runs `omarchy-theme-set-icons`. Make sure Papercraft is the active set (`omarchy icons set papercraft`).

## The skill

`skills/papercraft-icons/` is an AI-agent skill (OpenCode / agents `SKILL.md` format) that teaches an agent to design icons in this language and install them:

- the design language: 512×512 canvas, the 1.2 wrapper, safe area, hard offset shadows, rounded geometry, readable sizes;
- Omarchy's `{{ icon_* }}` role system, raw palette keys, painted cutouts vs. real holes, and when to pin brand colors as a static SVG;
- the full workflow: finding an app's `Icon=` name and original art, previewing variants in the current theme, installing to the overlay, checking the rendered file and hicolor symlink, verifying live in the Omarchy launcher, and pitfalls such as saving rendered SVG as `.svg.tpl`;
- `scripts/preview.py`, which resolves a template against the current theme's icon palette and renders 256/64/32px previews.

Install it for OpenCode (and link it into `~/.agents/skills` for other agent harnesses):

```sh
./install.sh --skill
```

or manually:

```sh
cp -R skills/papercraft-icons ~/.config/opencode/skills/papercraft-icons
```

Preview any template yourself:

```sh
python3 skills/papercraft-icons/scripts/preview.py \
  opencode-rune.svg.tpl /tmp/icon-preview
```

## Repository layout

```
*.svg.tpl                     theme-aware Papercraft templates (overlay icons)
*.svg                         static brand icons
skills/papercraft-icons/      the AI agent skill (SKILL.md + preview script)
install.sh                    manual overlay + skill installer
preview.png                   set preview (drawn in Tokyo Night)
```

The icons sit at the repository root so Omarchy's `omarchy icons install` can use the repo directly as an icon set.

## Notes

- Design language follows Omarchy's stock Papercraft set (`/usr/share/omarchy/icons/papercraft/`).
- Icons are drawn in this style, not official artwork; all trademarks and logos belong to their respective owners.
- License: MIT (see `LICENSE`).