# Build notes — 8192eu.ko for R36S dArkOSRE (kernel 4.4.189)

How the `8192eu.ko` in the release was compiled (2026-12-14). The module was
verified structurally (aarch64 ELF, vermagic, USB alias) and then **tested
and confirmed working** on a physical R36S running dArkOSRE.

## Target

- Device: R36S (Rockchip RK3326, aarch64)
- Firmware: dArkOSRE (southoz), kernel **4.4.189**
- Module vermagic: `4.4.189 SMP mod_unload aarch64`
- USB alias present: `usb:v2357p0107` (TP-Link TL-WN821N v5/v6)

## Kernel tree

- Source: `christianhaitian/linux`, branch `odroidgoA-4.4.y` (same 4.4.189
  base as dArkOSRE)
- Sparse checkout; extra patterns added: `**/Kconfig*`, `arch/arm/include`,
  `tools/`; a stub `fs/exfat/Kconfig` was created (submodule in the tree)
- Config: `odroidgoa_tweaked_defconfig`, with `CONFIG_LOCALVERSION_AUTO`
  disabled so the vermagic stays a clean `4.4.189` (no git suffix)
- Relevant config: `CONFIG_MODULES=y`, `CONFIG_SMP=y`,
  `CONFIG_PREEMPT_VOLUNTARY=y`, no `CONFIG_MODVERSIONS`, no mandatory module
  signing, `CONFIG_CFG80211=y`
- Toolchain: `gcc-aarch64-linux-gnu` 13.3; a `python` → `python3` shim was
  needed for the kernel's gcc-wrapper

## Driver source

- `Mange/rtl8192eu-linux-driver`, branch `realtek-4.4.x`
- Realtek vendor version `v5.6.4_35685.20191108_COEX20171113-0047`, GPL
- The USB ID `0x2357:0x0107` was already in the driver's USB table
  (`RTL8192E`), no ID patch needed

## Makefile / build adjustments

- `PLATFORM_ARM_AARCH64=y`, `I386_PC=n`
- The line `EXTRA_CFLAGS += $(ccflags-y)` was commented out (it recurses in
  modpost against this kernel tree)
- Built with `KCFLAGS=-w`: gcc 13 warnings become fatal through the 4.4
  kernel's gcc-wrapper otherwise

## Result

- `8192eu.ko`, ELF 64-bit ARM aarch64, ~2.1 MB
- vermagic `4.4.189 SMP mod_unload aarch64`, alias `usb:v2357p0107`

## Caveats

- The defconfig used is the presumed dArkOSRE config. If a given dArkOSRE
  build diverges in config symbols that affect struct layout, the module may
  refuse to load — the installer reports this and the uninstaller removes
  everything.
- A firmware update that changes the kernel version requires recompiling
  against the new tree; the installer refuses mismatched kernels.
