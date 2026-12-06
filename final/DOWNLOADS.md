# Downloads

Production builds for **USB ISO Mount**. Binaries are published as [GitHub Release](https://github.com/ujjwaljha/USB-ISO-Mount/releases) assets (not committed to git).

**Current release:** [v1.3.1](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.1)

| Platform | Product | Status | Download | SHA-256 |
| --- | --- | --- | --- | --- |
| Linux x64 | CLI (`usb_iso`) | Published | [usb_iso-1.3.1-linux-x64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-x64.tar.gz) | `86a9c121711ba8434ddac5e03cade66f7431eb26e3ed51c2bcecd0bc7600aff7` |
| Linux arm64 | CLI (`usb_iso`) | Published | [usb_iso-1.3.1-linux-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-arm64.tar.gz) | `aa310a27e6db14fdd0fcd090800092d4cfb7f33609fee36c1efe80be49ae19e9` |
| Linux arm | CLI (`usb_iso`) | Published | [usb_iso-1.3.1-linux-arm.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-arm.tar.gz) | `9e8636efbbbd4d33c63c5bba73873df71ec6d8c3a3c8cf85e428b4ef4434819d` |
| Windows x64 | CLI (`usb_iso`) | Published | [usb_iso-1.3.1-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-windows-x64.zip) | `93880d6c25be7e39cbed4188756b3a473909cf2abcb5ad208f65fdf8a9494625` |
| Windows x64 | GUI (`USBISOMount`) | CI (manifest embed fix) | [usb_iso_mount-0.1.0-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso_mount-0.1.0-windows-x64.zip) | see release `SHA256SUMS-windows-app.txt` when present |
| macOS arm64 | CLI (`usb_iso`) | Published | [usb_iso-1.3.1-macos-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-macos-arm64.tar.gz) | `efa386eee6a925daad79245f9527972f0daaa7197f1dac1e2b38a18b48b0f2c8` |
| macOS arm64 | GUI (`USB ISO Mount.app`) | Published | [usb_iso_mount-0.1.0-macos-arm64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso_mount-0.1.0-macos-arm64.zip) | `4c0d7c3d67b70f85b5573e898673841e8533f2803d7daaa44307af3b5ec9559b` |

Checksum files on the release: `SHA256SUMS-linux.txt`, `SHA256SUMS-windows-cli.txt`, `SHA256SUMS-macos-cli.txt`, `SHA256SUMS-macos-app.txt`. Linux sums are also in [`final/linux/SHA256SUMS.txt`](linux/SHA256SUMS.txt).

## Supported platforms (project)

| Surface | macOS | Windows | Linux |
| --- | --- | --- | --- |
| Flutter GUI (`app/`) | Yes | Yes | No |
| CLI (`packages/usb_iso_cli`) | Yes | Yes | Best-effort |

## What this environment could build

This packaging run used a **Linux x64** host for native/cross Linux CLI binaries. Windows and macOS packages were produced on GitHub Actions runners (`windows-latest` / `macos-latest`).

- **Shipped:** Linux CLI (x64/arm64/arm), Windows CLI, macOS CLI + GUI.
- **Windows GUI:** CI previously failed with MSVC `LNK1327` / `mt.exe` when the linker invoked `mt.exe` for `runner.exe.manifest`. The manifest is now embedded via `Runner.rc` (`RT_MANIFEST`) so that pass is avoided. If the zip is still missing from the release, build on a Windows machine with Flutter:

```bash
./scripts/build_release_app.sh
```

## Quick start

**Linux CLI**

```bash
tar -xzf usb_iso-1.3.1-linux-x64.tar.gz
cd usb_iso-1.3.1-linux-x64
chmod +x usb_iso
./usb_iso list
sudo ./usb_iso make --iso /path/to.iso --disk sdX --yes
```

Optional packages: `wimtools`, `parted`, `dosfstools`, `exfatprogs`.

**Windows CLI**

Extract `usb_iso-1.3.1-windows-x64.zip` and run `usb_iso.exe` from an Administrator terminal.

**macOS**

Extract the CLI tarball or GUI zip from the release. Optional: `brew install wimlib` for large Windows installer WIMs.

## Layout in this folder

```
final/
  DOWNLOADS.md          # this file
  linux/                # checksums + notes for Linux CLI
  windows/              # notes for Windows CLI + GUI
  macos/                # notes for macOS CLI + GUI
```

Large binaries stay on the GitHub Release; this tree documents what to download and how it was produced.
