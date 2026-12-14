**English** | [Português (Brasil)](README.pt-BR.md)

# TP-Link TL-WN821N v6 (RTL8192EU) Wi-Fi driver for R36S — dArkOSRE/ArkOS

Prebuilt kernel driver that makes the **TP-Link TL-WN821N v5/v6** USB Wi-Fi
adapter (Realtek RTL8192EU chipset, USB ID `2357:0107`) work on the **R36S
running dArkOSRE** (kernel **4.4.189**, aarch64). dArkOSRE does not ship this
driver; this package installs the `8192eu.ko` module compiled against the
ArkOS kernel tree (christianhaitian/linux, branch `odroidgoA-4.4.y`, the same
4.4.189 base used by dArkOSRE).

> 📦 **Download:** get `tl-wn821n-v6-r36s.zip` from the
> [latest release](../../releases/latest) — it contains the compiled
> `8192eu.ko` module plus the install/uninstall scripts. This repository
> holds the documentation and scripts; the binary ships as a release asset.

> ⚠️ Compiled and structurally verified (architecture, vermagic and USB
> alias), but **not yet tested on a physical R36S**. If something goes wrong,
> the uninstaller undoes everything.

## What's in the package

- `TL-WN821N-v6/8192eu.ko` — the driver (vermagic `4.4.189 SMP mod_unload aarch64`)
- `TL-WN821N-v6/Instalar driver.sh` — installer (validates the kernel before touching anything; messages in Portuguese)
- `TL-WN821N-v6/Desinstalar driver.sh` — removes the driver completely

## How to install

1. Power off the R36S, remove the SD card and put it in your PC.
2. Copy the whole **`TL-WN821N-v6`** folder into the **`tools`** folder of the
   ROMs partition (`EASYROMS`): it should end up as `tools/TL-WN821N-v6/`.
   - With two cards, use the `tools` folder the menu actually shows
     (`roms/tools` or `roms2/tools`).
3. Put the card back, boot the R36S, and plug the adapter through a USB-C OTG
   converter into the **OTG** port (the bottom one marked "OTG" — **not** the
   "DC" charging port).
4. In the menu: **Options → Tools → TL-WN821N-v6 → Instalar driver**.
   - The installer checks that the kernel is 4.4.189. If it isn't, it refuses
     and installs nothing.
   - It copies the module to `/lib/modules/4.4.189/...`, runs `depmod`,
     enables autoload at boot (`/etc/modules-load.d/8192eu.conf`) and loads
     the driver right away.
5. Go to **Options → WIFI**, pick your network and enter the password.
   - The TL-WN821N is **2.4 GHz only** — 5 GHz networks won't show up.
   - If no network appears, reboot with the adapter already plugged in and
     try again.

## How to uninstall

**Options → Tools → TL-WN821N-v6 → Desinstalar driver**. It unloads the
module, deletes the file and removes the boot autoload. Afterwards you can
delete the `tools/TL-WN821N-v6` folder from the card.

## Notes

- **A dArkOSRE/ArkOS update may remove the driver** (if it replaces the
  kernel or the modules folder). If Wi-Fi stops working after an update, run
  the installer again — if the kernel version changed, the installer will
  refuse and the module needs to be recompiled (see [BUILD.md](BUILD.md)).
- The adapter draws a fair amount of power from the OTG port; if the device
  shuts down or Wi-Fi drops on battery, try with the charger plugged in.
- Why this exists: dArkOSRE ships drivers for rtl8192cu, rtl8821cu,
  rtl8812au and mt7601u dongles, but not for the RTL8192EU used in the
  TL-WN821N v5/v6. The v4 revision (RTL8192CU) works out of the box; v5/v6
  need this module.

## License

The driver source is the Realtek vendor driver as maintained in
[Mange/rtl8192eu-linux-driver](https://github.com/Mange/rtl8192eu-linux-driver)
(branch `realtek-4.4.x`, vendor version v5.6.4), licensed under the **GPL**.
The compiled `8192eu.ko` in the release is a derivative of that GPL code;
corresponding source is available from the upstream repository above, and
[BUILD.md](BUILD.md) documents exactly how it was built. The install scripts
and documentation in this repository are also GPL-3.0.
