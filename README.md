# Mac mini (Late 2014) Wi-Fi fix for Debian

Fixes missing Wi-Fi on the Mac mini Late 2014 (Macmini7,1) by installing
Broadcom's proprietary `wl` driver (`broadcom-sta-dkms`) from Debian's repositories.

## Symptoms

- No Wi-Fi networks show up after installing Debian
- `ip link` shows no wireless interface

## Requirements

- Debian (tested on: **<your Debian version here>**)
- A temporary internet connection (Ethernet or USB tethering), since Wi-Fi doesn't work until the fix is applied

## Check your chip first

```bash
lspci -nn | grep -i network
```

This guide is for Broadcom chips. Mine showed:

```
<paste your output here>
```

## Usage

```bash
git clone https://github.com/fisharun-cell/mac-mini-2014-wifi-linux-debian.git
cd mac-mini-2014-wifi-linux-debian
chmod +x fix-wifi.sh
./fix-wifi.sh
```

Then reboot.

## What the script does

1. Enables the `non-free` component in `/etc/apt/sources.list` if it isn't already enabled
2. Installs the kernel headers and `broadcom-sta-dkms`
3. Unloads conflicting open-source drivers (`b43`, `bcma`, `ssb`, etc.)
4. Loads the `wl` driver

## Troubleshooting

- **`broadcom-sta-dkms` can't be found:** make sure `non-free` is enabled in your apt sources, then run `sudo apt update` again. Newer Debian releases may use `/etc/apt/sources.list.d/debian.sources` instead of `sources.list`.
- **Wi-Fi disappears after reboot:** reboot once more after the install finishes, and check that `wl` is loaded with `lsmod | grep wl`.
- **Check which driver is in use:** `lspci -k | grep -A3 -i network`

## Notes

- The driver is proprietary and is installed from Debian's `non-free` repository. This repo contains no driver files, only an install script.
- Read any script before running it with `sudo`. Use at your own risk.

## License

MIT
