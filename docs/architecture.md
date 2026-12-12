# Architecture

## Goals

* One branding and configuration source shared by desktop and mobile targets
* Reproducible, scripted builds
* Clear separation between distro-agnostic assets and distro-specific build recipes

## High-level components

| Component | Purpose | Location |
|---|---|---|
| Desktop profile (Archiso) | Arch-based live ISO and installer | `desktop/archiso/` |
| Desktop profile (Debian) | Debian live-build ISO with KDE | `desktop/debian/` |
| Mobile recipes | postmarketOS device and image config | `mobile/` |
| Theme packs | Emoji and icon packs | `themes/` |
| Shared branding | Wallpapers, logos, color schemes | `branding/` |
| Tooling | Validators and build helpers | `tools/` |
| Specs and docs | Design documents | `docs/` |

## Desktop target

* Base: Archiso (Arch Linux) or Debian stable with live-build. The choice is open (see the open questions below).
* Desktop environment: KDE Plasma with SDDM
* Installer: to be chosen (Calamares is the common option for both bases)
* Output: ISO image, SHA256 checksum, and a release manifest

## Mobile target

* Base: postmarketOS, built with pmbootstrap
* Interface: a touch-friendly shell selected per device
* Output: device image per supported device, plus flashing instructions

## Theme packs

* A theme pack is a directory with a `manifest.json` file and assets
* Packs are validated by `tools/` before they are packaged
* See `docs/theme-pack-spec.md` for the full format

## Build pipeline (planned)

1. Validate theme packs and branding assets
2. Build desktop ISO (Archiso or Debian live-build)
3. Build mobile images (pmbootstrap)
4. Generate checksums and release manifest
5. Publish artifacts

## Open questions

* Archiso or Debian + KDE for the desktop base
* Which postmarketOS reference device to target first
* Installer choice
* Hosting for ISO and image artifacts
