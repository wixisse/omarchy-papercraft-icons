#!/usr/bin/env bash
# Install these Papercraft icons into the user's Omarchy overlay.
# Usage: ./install.sh [--set NAME] [--skill]
set -euo pipefail

repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
config=${XDG_CONFIG_HOME:-$HOME/.config}
set_name=papercraft
install_skill=false

usage() {
  cat <<'EOF'
Usage: ./install.sh [--set NAME] [--skill]

  --set NAME   Overlay set directory to install into (default: papercraft)
  --skill      Also install the papercraft-icons skill for AI agents into
               ~/.config/opencode/skills/papercraft-icons (and link it in
               ~/.agents/skills when that directory exists)
  -h, --help   Show this help
EOF
}

while (( $# )); do
  case "$1" in
    --set)
      [[ $# -ge 2 ]] || { echo "Error: --set needs a value" >&2; exit 1; }
      set_name=$2
      shift 2
      ;;
    --skill)
      install_skill=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Error: unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ ! $set_name =~ ^[a-z0-9_][a-z0-9._+-]*$ ]]; then
  echo "Error: invalid set name: $set_name" >&2
  exit 1
fi

dest="$config/omarchy/icons/$set_name"
shopt -s nullglob
icons=("$repo"/*.svg.tpl "$repo"/*.svg)
(( ${#icons[@]} > 0 )) || { echo "Error: no icons found in $repo" >&2; exit 1; }

mkdir -p "$dest"
for icon in "${icons[@]}"; do
  install -m644 "$icon" "$dest/$(basename -- "$icon")"
done
echo "Installed ${#icons[@]} icons into $dest"

# Launchers that look for raster PNGs before scalable SVGs (Switchblade does)
# keep showing an old hicolor PNG even after Omarchy links the new icon set's
# SVG. Move those stale copies aside so the rendered icon set wins. A real
# (non-symlink) SVG in scalable/apps would also stop Omarchy creating its link,
# so move it aside the same way.
backup="$HOME/.local/state/omarchy/papercraft-icon-backups"
for icon in "${icons[@]}"; do
  name=$(basename -- "$icon")
  name=${name%.tpl}
  stem=${name%.svg}
  link="$HOME/.local/share/icons/hicolor/scalable/apps/$name"
  if [[ -f $link && ! -L $link ]]; then
    mkdir -p "$backup/scalable/apps"
    mv "$link" "$backup/scalable/apps/$name"
  fi
  for raster in "$HOME/.local/share/icons/hicolor"/*/apps/"$stem".png; do
    rel=${raster#"$HOME/.local/share/icons/hicolor/"}
    mkdir -p "$backup/$(dirname -- "$rel")"
    mv "$raster" "$backup/$rel"
  done
done
if [[ -d $backup ]]; then
  echo "Moved shadowing hicolor rasters aside into $backup"
fi

if command -v omarchy-theme-set-icons >/dev/null 2>&1; then
  active=$(omarchy-icons-current --id 2>/dev/null || true)
  omarchy-theme-set-icons
  if [[ -n $active && $active != "$set_name" ]]; then
    echo "Active icon set is '$active'. Switch with: omarchy icons set $set_name"
  fi
else
  echo "omarchy-theme-set-icons not found; skipping redraw."
fi

if $install_skill; then
  skill_src="$repo/skills/papercraft-icons"
  skill_dest="$config/opencode/skills/papercraft-icons"
  if [[ ! -f $skill_src/SKILL.md ]]; then
    echo "Error: $skill_src/SKILL.md is missing" >&2
    exit 1
  fi
  mkdir -p "$skill_dest"
  cp -R "$skill_src/." "$skill_dest/"
  chmod +x "$skill_dest/scripts/preview.py" 2>/dev/null || true
  echo "Installed skill into $skill_dest"
  agents_skills="$HOME/.agents/skills"
  if [[ -d $agents_skills ]]; then
    ln -sfn "$skill_dest" "$agents_skills/papercraft-icons"
    echo "Linked skill into $agents_skills/papercraft-icons"
  fi
fi