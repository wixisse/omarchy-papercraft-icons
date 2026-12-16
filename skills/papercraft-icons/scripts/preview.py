#!/usr/bin/env python3
"""Preview an Omarchy icon template in the current theme's icon palette.

Usage: preview.py <icon.svg.tpl> <out-dir> [size ...]

Resolves {{ role }} tokens from `omarchy-theme-color --all |
omarchy-theme-icon-palette`, handles `{{ mix a b 50% }}`, `mix_strip`, and
`mix_rgb`, writes <out-dir>/<name>-resolved.svg and <out-dir>/<name>-<size>.png
for each size (default: 256 64 32).
"""
import os
import re
import subprocess
import sys


def fail(message):
    print(f"preview.py: {message}", file=sys.stderr)
    sys.exit(1)


def read_palette():
    try:
        colors = subprocess.run(
            ["omarchy-theme-color", "--all"],
            check=True,
            capture_output=True,
            text=True,
        ).stdout
        icons = subprocess.run(
            ["omarchy-theme-icon-palette"],
            input=colors,
            check=True,
            capture_output=True,
            text=True,
        ).stdout
    except OSError as exc:
        fail(f"could not run omarchy-theme-color / omarchy-theme-icon-palette ({exc})")
    except subprocess.CalledProcessError as exc:
        fail(f"could not read the current theme palette ({exc})")
    values = {}
    # Plain theme palette keys (red, orange, bright_yellow, ...) first, then
    # the derived icon roles override anything of the same name.
    for line in colors.splitlines():
        if "\t" in line:
            key, value = line.split("\t", 1)
            values[key] = value
    roles = {}
    for line in icons.splitlines():
        if "\t" in line:
            key, value = line.split("\t", 1)
            roles[key] = value
    if not roles:
        fail("omarchy-theme-icon-palette printed no roles; is an Omarchy theme active?")
    values.update(roles)
    return values


def parse_hex(color):
    if not re.fullmatch(r"#[0-9a-fA-F]{6}", color or ""):
        raise ValueError(f"not a hex color: {color!r}")
    return [int(color[i : i + 2], 16) for i in (1, 3, 5)]


def mix(start, end, amount):
    if amount.endswith("%"):
        amount = float(amount[:-1]) / 100
    else:
        amount = float(amount)
        if amount > 1:
            amount /= 100
    amount = min(1.0, max(0.0, amount))
    first, second = parse_hex(start), parse_hex(end)
    channels = [int(first[i] * (1 - amount) + second[i] * amount + 0.5) for i in range(3)]
    return "#" + "".join(f"{channel:02x}" for channel in channels)


def token_value(expression, values):
    if expression in values:
        return values[expression]
    parts = expression.split()
    if len(parts) == 4 and parts[0] in ("mix", "mix_strip", "mix_rgb"):
        kind, first, second, amount = parts
        try:
            color = mix(values.get(first, first), values.get(second, second), amount)
        except ValueError as exc:
            fail(str(exc))
        if kind == "mix_strip":
            return color[1:]
        if kind == "mix_rgb":
            return ",".join(str(int(color[i : i + 2], 16)) for i in (1, 3, 5))
        return color
    return None


def main():
    if len(sys.argv) < 3:
        fail("usage: preview.py <icon.svg.tpl> <out-dir> [size ...]")
    template, out_dir, *sizes = sys.argv[1:]
    sizes = sizes or ["256", "64", "32"]

    try:
        with open(template, encoding="utf-8") as handle:
            text = handle.read()
    except OSError as exc:
        fail(f"could not read {template} ({exc})")

    values = read_palette()
    missing = []

    def replace(match):
        expression = match.group(1).strip()
        value = token_value(expression, values)
        if value is None:
            missing.append(expression)
            return match.group(0)
        return value

    resolved = re.sub(r"\{\{\s*([^{}]+?)\s*\}\}", replace, text)
    if missing:
        fail("unknown template token(s): " + ", ".join(sorted(set(missing))))
    if "{{" in resolved and "}}" in resolved:
        fail("unresolved {{ ... }} remains in the template")

    os.makedirs(out_dir, exist_ok=True)
    name = os.path.basename(template)
    for suffix in (".svg.tpl", ".svg"):
        if name.endswith(suffix):
            name = name[: -len(suffix)]
            break

    svg_path = os.path.join(out_dir, f"{name}-resolved.svg")
    with open(svg_path, "w", encoding="utf-8") as handle:
        handle.write(resolved)

    rendered = [svg_path]
    for size in sizes:
        png_path = os.path.join(out_dir, f"{name}-{size}.png")
        try:
            subprocess.run(
                ["rsvg-convert", "-w", size, "-h", size, svg_path, "-o", png_path],
                check=True,
                capture_output=True,
                text=True,
            )
        except OSError:
            fail("rsvg-convert not found (install librsvg)")
        except subprocess.CalledProcessError as exc:
            fail(f"rsvg-convert failed for {template}: {exc.stderr.strip()}")
        rendered.append(png_path)

    print("\n".join(rendered))


if __name__ == "__main__":
    main()