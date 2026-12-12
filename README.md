# linux-cherry

A Linux distribution project with two targets:

* Desktop ISO built on Archiso (Arch) or Debian with KDE Plasma
* Mobile builds based on postmarketOS

The project also ships a custom emoji and icon theme pack format (see `docs/theme-pack-spec.md`).

## Roadmap

### Phase 0: Foundations (current)
* Repository structure, documentation, and specs
* Decide on base-distro path for desktop (Archiso vs Debian + KDE)
* Define the theme pack manifest format

### Phase 1: Desktop ISO
* Option A: Archiso profile, with KDE Plasma, base packages, and an installer
* Option B: Debian live-build profile, with KDE Plasma (plasma-desktop, sddm)
* Branding overlay: wallpapers, boot splash, SDDM and Plasma themes
* Automated ISO builds in CI, with checksums published per release
* Test matrix: QEMU boot, UEFI and BIOS, live session, install to disk

### Phase 2: Theme packs
* Icon theme packs and emoji packs installable from the `themes/` tree
* Validator tool for manifests and asset dimensions
* Packaging for both desktop and mobile targets

### Phase 3: Mobile via postmarketOS
* Device support tracking (start with one reference device)
* pmbootstrap-based build recipes in `mobile/`
* Touch-friendly shell and app defaults
* Image flashing and first-boot documentation

### Phase 4: Release engineering
* Versioning scheme and changelog process
* Signed artifacts and reproducible build goals
* Public mirror and update channel

## Repository layout

See `docs/architecture.md` and the directory tree in that file.

## Status

Early stage. Nothing here is a working ISO yet.
