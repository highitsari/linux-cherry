#!/usr/bin/env bash
# Runs inside the chroot of the live system during mkarchiso.
# Argument 1 is the architecture (x86_64).
set -e -u

log() { echo "[customize_airootfs] $*"; }

log "Setting locale"
sed -i 's/#en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen
locale-gen

log "Creating live user"
if ! id liveuser >/dev/null 2>&1; then
  useradd -m -G wheel -s /bin/bash liveuser
fi
passwd -d liveuser
chown -R liveuser:liveuser /home/liveuser

log "Enabling services"
systemctl enable NetworkManager.service
systemctl enable sddm.service
systemctl set-default graphical.target

log "Done"
