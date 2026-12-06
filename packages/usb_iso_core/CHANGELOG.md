# Changelog

## 1.4.1

- macOS raw ISO write: ignore `F_FULLFSYNC` / `fsync` ENOTTY on the
  authopen disk FD so a finished write is not reported as a failure

## 1.4.0

- Fedora-family ISOs are told apart: Live media boots with
  `root=live:CDLABEL=<volume id> rd.live.image iso-scan/filename=`, install
  media with `inst.stage2=hd:LABEL=ISOBOOT:`
- Arch ISOs boot with `img_dev=/dev/disk/by-label/ISOBOOT img_loop=` and load
  the bundled microcode images before the initramfs
- ISO 9660 paths keep Joliet casing and drop `;1` / trailing dots, as GRUB does
- GRUB menu strings escape `$`; verification checks the escaped title
- Add/refresh mount `EFIBOOT` after a re-plug: Windows assigns a drive letter
  to the EFI System Partition, macOS mounts the slice by name
- A cancelled or incomplete add removes the partial ISO from `/isos`

## 1.3.1

- GRUB Windows entries try `Sources` / `EFI/BOOT` casings on exFAT
- Write the GRUB menu after copying payloads, and verify every menu title
- Keep Add/Refresh visible when only `/isos` is mounted
- Unmount Linux `/tmp` partition mounts before eject
- Report `/isos` files that refresh cannot turn into a menu entry

## 1.3.0

- Multiboot USB: GRUB menu on FAT32 `EFIBOOT` + exFAT `ISOBOOT`
- One Windows installer (extracted to the data volume root) plus Linux live ISOs in `/isos`
- Ubuntu/casper, Debian Live, Fedora, and Arch loop-boot entries
- Add another ISO to an existing multiboot USB without erasing
- Refresh the GRUB menu from `/isos` already on the stick
- Refuse add when the stick does not have enough free space
- Refuse refresh when no Windows Setup or Linux ISOs are on the stick

## 1.2.0

- Standalone USB format (FAT32, exFAT, NTFS) without writing an ISO

## 1.1.0

- Classify Windows x64/ARM, WinPE, and Linux live ISOs
- Dual FAT32+NTFS layout on Windows for installer files over 4 GB
- Split oversized WIM and ESD images on macOS and Linux
- Raw-write hybrid Linux ISOs
- Cancel, flush, and light verify after write
- Optional SD / Thunderbolt targets
- Linux host support

## 1.0.0

- List removable USB disks on macOS and Windows
- Mount Windows installer ISOs
- Write a FAT32 UEFI bootable USB, splitting oversized `install.wim` files
