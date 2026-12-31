# Metropolis STM

Metropolis STM is a geometric sans-serif based on
[Metropolis](https://github.com/sitapix/metropolis) by
[Chris Simpson](https://github.com/chrismsimpson), redrawn slightly narrower
with a single-storey `a`. It comes in five weights, Light, Regular, Medium,
Semi Bold and Bold, each with an italic, and covers Latin.

## Installation

| Format | Location | Use |
|---|---|---|
| OTF | `fonts/otf/` | macOS and design apps |
| TTF | `fonts/ttf/` | Windows; hinted static fonts |
| Variable TTF | `fonts/variable/` | Apps with variable font support, `wght` 300-700 |
| WOFF2 | `fonts/webfonts/` | Websites; static and variable fonts |

## Features

| Feature | OpenType tag |
|---|---|
| Double-storey `a` | `ss01` |
| `l` with tail | `ss02` |
| Slashed zero | `ss03`, `zero` |
| Dotted zero | `ss04` |
| Table numbers: figures and math symbols of equal width | `ss05`, `tnum` |

Combine table numbers with either alternate zero.

## Web use

```css
@font-face {
  font-family: "Metropolis STM";
  src: url("MetropolisSTM[wght].woff2") format("woff2");
  font-weight: 300 700;
  font-style: normal;
}

@font-face {
  font-family: "Metropolis STM";
  src: url("MetropolisSTM-Italic[wght].woff2") format("woff2");
  font-weight: 300 700;
  font-style: italic;
}

body { font-family: "Metropolis STM", sans-serif; }
```

## Build

Edit the two Glyphs files in [`sources/`](./sources/). Thin and Black are
masters for interpolation only. Install [uv](https://docs.astral.sh/uv/) and
Python 3.12, then run:

```sh
make venv     # Install the pinned toolchain
make          # Build OTF, TTF, variable TTF and WOFF2
make check    # Check the built fonts
```

The [development notes](./documentation/development.md) and the
[changes from r11](./documentation/changes-from-r11.md) come from the original
project. The [specimen site](./specimen/) shows Metropolis STM. The artwork
in `documentation/` still shows the original Metropolis.

## Credits

[Chris Simpson](https://github.com/chrismsimpson) designed Metropolis.
[Steven](https://github.com/sitapix) maintains the
[fork](https://github.com/sitapix/metropolis) this project builds on.

## License

The fonts use the [Unlicense](./UNLICENSE). Specimen Builder uses the
[Apache License 2.0](./specimen/LICENSE.txt).
