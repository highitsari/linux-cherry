#!/usr/bin/env bash
# Build the linux-cherry live ISO from this archiso profile using mkarchiso.
# Must run as root on an Arch Linux host with the archiso package installed.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORK_DIR="${WORK_DIR:-$SCRIPT_DIR/work}"
OUT_DIR="${OUT_DIR:-$SCRIPT_DIR/out}"

if [[ "$(id -u)" -ne 0 ]]; then
  echo "error: run this script as root (mkarchiso needs root)" >&2
  exit 1
fi

if ! command -v mkarchiso >/dev/null 2>&1; then
  echo "error: mkarchiso not found. Install it with: pacman -S archiso" >&2
  exit 1
fi

mkdir -p "$OUT_DIR"

echo "Building linux-cherry ISO"
echo "  profile: $SCRIPT_DIR"
echo "  work dir: $WORK_DIR"
echo "  output dir: $OUT_DIR"

mkarchiso -v -w "$WORK_DIR" -o "$OUT_DIR" "$SCRIPT_DIR"

echo "Build finished. Output:"
ls -lh "$OUT_DIR"

(
  cd "$OUT_DIR"
  sha256sum ./*.iso > SHA256SUMS
)
echo "Checksum written to $OUT_DIR/SHA256SUMS"
