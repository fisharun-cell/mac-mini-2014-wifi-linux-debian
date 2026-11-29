#!/bin/bash
set -e

# Enable "non-free" (not just "non-free-firmware") in sources.list
if ! grep -qE '\bnon-free( |$)' /etc/apt/sources.list; then
    sudo sed -i -E 's/\bmain\b/main contrib non-free/' /etc/apt/sources.list
fi

sudo apt update
sudo apt install -y "linux-headers-$(uname -r)" broadcom-sta-dkms

# Unload conflicting drivers (ignore errors if they aren't loaded)
sudo modprobe -r b44 b43 b43legacy ssb brcmsmac bcma 2>/dev/null || true
sudo modprobe wl

echo "Done! Wi-Fi should now work. Reboot to make sure it persists."
