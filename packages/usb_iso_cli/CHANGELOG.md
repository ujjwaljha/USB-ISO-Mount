# Changelog

## 1.3.2

- macOS raw Linux/hybrid write no longer fails after a successful write when
  `F_FULLFSYNC` returns ENOTTY on the authopen disk FD (core 1.4.1)

## 1.3.1

- `list` prints the bus type (USB, SD, …) after the size
- `add` / `refresh` find `EFIBOOT` on a re-plugged stick (core 1.4.0)

## 1.3.0

- `make --iso Win11.iso --iso ubuntu.iso` writes a GRUB multiboot USB
- `add --iso` copies one or more images onto an existing multiboot USB
- `refresh` rebuilds the GRUB menu from files already on the stick

## 1.2.0

- `format --disk` erases a USB and formats it as FAT32, exFAT, or NTFS

## 1.1.0

- Detect Windows ARM, WinPE, and Linux ISOs
- `list --advanced` and `make --advanced` for SD / Thunderbolt
- Linux disk ids (`sda`) and raw ISO writes

## 1.0.0

- Add `list`, `mount`, `unmount`, and `make` commands
- Require `ERASE` or `--yes` before wiping a USB drive
- Support `--dry-run` validation
