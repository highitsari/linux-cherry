# Architecture

## Goals

* Open source end to end, with no telemetry and reproducible, auditable builds
* One branding and configuration source shared by desktop and mobile targets
* Clear separation between distro-agnostic assets and distro-specific build recipes

## High-level components

| Component | Purpose | Location |
|---|---|---|
| Desktop profile (Archiso) | Arch-based live ISO, KDE Plasma, installer launch | `desktop/archiso/` |
| Installer (Calamares) | Custom config with dual-boot detection and partition sizing | `desktop/installer/` |
| Compatibility layers | Wine, Proton, Bottles, Darling package sets and setup | `desktop/compat/` |
| Desktop profile (Debian) | Alternative live-build ISO with KDE (under evaluation) | `desktop/debian/` |
| Mobile recipes | postmarketOS device and image config | `mobile/` |
| Theme packs | Emoji and icon packs | `themes/` |
| Shared branding | Wallpapers, logos, color schemes | `branding/` |
| Tooling | Validators, build helpers, manifest generation | `tools/` |
| Specs and docs | Design documents | `docs/` |

## Open source transparency and auditability

* All sources (profiles, installer config, scripts, specs) are in this repository.
* No telemetry, analytics, or crash reporting in the default install. Any network service is opt-in.
* Every release publishes SHA256 checksums, a release manifest with exact package versions, and build logs.
* Builds are scripted so third parties can rebuild and compare checksums.
* Package sources are limited to official upstream repositories, listed in the repo for review.

## Desktop target

* Base: Arch Linux via archiso for the live environment and installed system. Debian live-build remains under evaluation.
* Desktop environment: KDE Plasma with SDDM
* Live environment: archiso profile with an airootfs overlay, KDE Plasma, Calamares, and the compatibility layer packages. Supports UEFI and BIOS boot.
* Installer: Calamares with a custom configuration (see below)
* Output: ISO image, SHA256 checksum, and a release manifest

### Installer (Calamares) design

* Dual-boot detection: at startup the installer probes disks for existing Windows installs (Microsoft EFI boot entries, NTFS partitions) and other Linux installs. Results are shown before any change.
* Partition size chooser: the user selects a size for linux-cherry. The installer computes options from unallocated space or from a shrinkable existing partition, and only offers shrinking when the filesystem check passes.
* Safety: existing partitions are never modified without an explicit confirmation step.
* Bootloader: when another OS is detected, the boot menu is configured to list it alongside linux-cherry.

### Compatibility layers design

* Windows (.exe): Wine, Proton, and Bottles. Bottles manages isolated Wine prefixes per application. Installed as optional packages.
* macOS (.dmg and Mach-O): Darling, treated as experimental. A .dmg must be mounted or extracted to reach the app bundle before it runs. Compatibility varies by application.
* Per-application support status will be tracked in `docs/compatibility.md` (planned).

## Mobile target

* Base: postmarketOS, built with pmbootstrap
* Interface: a touch-friendly shell selected per device
* Output: device image per supported device, plus flashing instructions

## Theme packs

* A theme pack is a directory with a `manifest.json` file and assets
* Packs are validated by `tools/` before they are packaged
* See `docs/theme-pack-spec.md` for the full format

## Build pipeline (planned)

1. Validate theme packs, branding assets, and installer configuration
2. Build desktop ISO with archiso (mkarchiso)
3. Build mobile images (pmbootstrap)
4. Generate checksums and release manifest with package versions
5. Publish artifacts with build logs

## Open questions

* Whether to keep Debian live-build as a second desktop base or drop it
* Which postmarketOS reference device to target first
* Darling coverage: which macOS app classes to document as supported
* Hosting for ISO and image artifacts
