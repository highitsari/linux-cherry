# linux-cherry

A Linux distribution project with two targets:

* Desktop ISO built on Archiso (Arch Linux) or Debian with KDE Plasma
* Mobile builds based on postmarketOS

The project also ships a custom emoji and icon theme pack format (see `docs/theme-pack-spec.md`).

## Core features

### 1. Open source transparency and auditability

* All source for the distribution, installer configuration, branding, and build scripts lives in this repository under an open source license.
* No telemetry: the default install ships with no usage reporting, crash uploads, or phone-home services. Any optional network service must be opt-in and documented.
* Malware-free auditability: every release publishes SHA256 checksums, a release manifest listing exact package versions, and build logs so that anyone can rebuild the ISO and compare results.
* Package sources are limited to official upstream repositories, and the list of enabled repositories is kept in the repo for review.
* Security reports and the review process are documented in the project docs (planned).

### 2. Compatibility layers for Windows and macOS software

* Windows applications (.exe): Wine, Proton, and Bottles integration so that common .exe installers and programs can run out of the box. Bottles is the default manager for creating isolated Wine prefixes per application.
* macOS applications (.dmg and Mach-O binaries): Darling integration as an experimental layer. A .dmg is a disk image, so the app bundle inside must be extracted before it can run. Darling compatibility varies by application, and not every macOS app will work.
* Compatibility layers are installed as optional packages so the base system stays small.
* Support status for individual applications will be tracked in `docs/compatibility.md` (planned).

### 3. Dual-boot installer (Calamares)

* The installer is Calamares with a custom configuration for linux-cherry.
* Dual-boot detection: the installer scans existing disks for Windows (Microsoft EFI boot entries and NTFS partitions) and other Linux installs, and shows them before any change is made.
* Automatic partition size chooser: the user picks a target size for linux-cherry, and the installer proposes sizes based on free space in the chosen disk or on a shrinkable existing partition. Shrinking is only offered when the filesystem check passes.
* Existing partitions are never modified without an explicit confirmation step.
* Bootloader setup adds linux-cherry to the existing boot menu when another OS is detected.

### 4. Arch-based archiso live environment

* The desktop live ISO is built with archiso from an Arch Linux profile in `desktop/archiso/`.
* The live session runs KDE Plasma with SDDM, and includes the Calamares installer and the compatibility layer packages.
* Build steps: profile definition (packages, airootfs overlay, profiledef.sh), then mkarchiso to produce the ISO, then checksum and manifest generation.
* The live environment supports both UEFI and BIOS boot.

## Roadmap

### Phase 0: Foundations (current)
* Repository structure, documentation, and specs
* Define the theme pack manifest format
* Confirm the desktop base decision (Archiso is the current focus for the live environment)

### Phase 1: Desktop ISO
* Archiso profile in `desktop/archiso/` with KDE Plasma and SDDM
* Calamares installer configuration with dual-boot detection and partition size chooser
* Compatibility layer packages: Wine, Proton, Bottles, and Darling (optional installs)
* Branding overlay: wallpapers, boot splash, SDDM and Plasma themes
* Automated ISO builds in CI, with checksums published per release
* Test matrix: QEMU boot for UEFI and BIOS, live session, install to disk, dual-boot install alongside Windows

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
