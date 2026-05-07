# MSI CoolerBoost Linux Toggle

One-click MSI CoolerBoost toggle for Linux laptops.

Tested on:
- MSI GF63 Thin
- MSI Katana
- Similar MSI laptops

## Features

- One-click CoolerBoost toggle
- Desktop shortcut support
- Start menu support
- Custom MSI icon
- Linux compatible

---

# Installation

## 1. Clone isw

```bash
git clone https://github.com/YoyPa/isw
cd isw
```

---

## 2. Enable EC write support

```bash
sudo modprobe ec_sys
echo 'ec_sys.write_support=1' | sudo tee /etc/modprobe.d/ec_sys.conf
sudo modprobe -r ec_sys
sudo modprobe ec_sys write_support=1
```

---

## 3. Create toggle script

Create:

```bash
~/coolerboost_toggle.sh
```

Paste:

```bash
#!/bin/bash

cd ~/isw

STATE=$(sudo ./isw -r 1 | grep -i "coolerboost")

if echo "$STATE" | grep -iq "on"; then
    sudo ./isw -b off
    notify-send "CoolerBoost OFF"
else
    sudo ./isw -b on
    notify-send "CoolerBoost ON"
fi
```

Make executable:

```bash
chmod +x ~/coolerboost_toggle.sh
```

---

## 4. Create desktop launcher

Create:

```bash
~/.local/share/applications/coolerboost-toggle.desktop
```

Paste:

```ini
[Desktop Entry]
Version=1.0
Type=Application
Name=CoolerBoost Toggle
Exec=/home/USERNAME/coolerboost_toggle.sh
Icon=/home/USERNAME/Pictures/msi.png
Terminal=true
Categories=Utility;
```

Then run:

```bash
chmod +x ~/.local/share/applications/coolerboost-toggle.desktop
update-desktop-database ~/.local/share/applications
```

---

# Notes

You may need sudo permissions configured for passwordless execution if you want true one-click behavior.

This setup massively reduced thermal throttling for me on Linux.
