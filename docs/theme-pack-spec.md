# Theme Pack Specification (draft v0.1)

This document defines custom emoji and icon theme packs for linux-cherry.

## Pack types

* `icon`: a set of application and system icons, in SVG (preferred) or PNG
* `emoji`: a set of emoji glyphs, in SVG or PNG, mapped to Unicode code points or custom shortcodes
* `combined`: both icon and emoji sets in one pack

## Directory layout

```
my-pack/
  manifest.json
  icons/
    scalable/
      apps/
      places/
      status/
  emoji/
    svg/
    png/
  LICENSE
  README.md
```

## manifest.json

```json
{
  "schemaVersion": 1,
  "id": "org.example.cherry-blossom",
  "name": "Cherry Blossom",
  "version": "0.1.0",
  "type": "combined",
  "author": "Example Author",
  "license": "CC-BY-4.0",
  "compatibility": {
    "desktop": true,
    "mobile": true
  },
  "icons": {
    "inherits": "hicolor",
    "directory": "icons"
  },
  "emoji": {
    "directory": "emoji",
    "format": "svg",
    "shortcodeMap": "emoji/shortcodes.json"
  }
}
```

## Field rules

* `id`: reverse-DNS, lowercase, unique across packs
* `version`: semantic versioning
* `license`: SPDX identifier
* `emoji.format`: `svg` or `png`; PNG assets must be 128x128 or larger
* Icon names follow the freedesktop Icon Naming Specification

## Emoji shortcodes

`emoji/shortcodes.json` maps shortcodes to asset filenames:

```json
{
  "cherry": "cherry.svg",
  "blossom": "blossom.svg"
}
```

## Validation

A valid pack must:

1. Contain a `manifest.json` that matches this schema
2. Reference only assets that exist
3. Use a license that permits redistribution
4. Not overwrite system icons without declaring `inherits`

Validator: planned in `tools/validate-pack/`.

## Installation (planned)

* Desktop: copied to `~/.local/share/icons/` or `/usr/share/icons/`
* Mobile: installed through the system package manager as a package

## Versioning

This spec is at draft v0.1. Breaking changes bump the major schema version.
