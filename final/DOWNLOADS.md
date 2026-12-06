# Downloads

Production builds for **USB ISO Mount**. Binaries are published as [GitHub Release](https://github.com/ujjwaljha/USB-ISO-Mount/releases) assets (not committed to git).

**Current release:** [v1.3.1](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.1)

| Platform | Product | Status | Download |
| --- | --- | --- | --- |
| Linux x64 | CLI (`usb_iso`) | Built here | [usb_iso-1.3.1-linux-x64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-x64.tar.gz) |
| Linux arm64 | CLI (`usb_iso`) | Cross-built here | [usb_iso-1.3.1-linux-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-arm64.tar.gz) |
| Linux arm | CLI (`usb_iso`) | Cross-built here | [usb_iso-1.3.1-linux-arm.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-arm.tar.gz) |
| Windows x64 | CLI (`usb_iso`) | CI / native Windows | [usb_iso-1.3.1-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-windows-x64.zip) |
| Windows x64 | GUI (`USBISOMount`) | CI / native Windows | [usb_iso_mount-0.1.0-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso_mount-0.1.0-windows-x64.zip) |
| macOS arm64 / x64 | CLI (`usb_iso`) | CI / native macOS | [Release assets](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.1) (`usb_iso-1.3.1-macos-*.tar.gz`) |
| macOS arm64 / x64 | GUI (`USB ISO Mount.app`) | CI / native macOS | [Release assets](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.1) (`usb_iso_mount-0.1.0-macos-*.zip`) |

Linux CLI SHA-256 checksums are also listed in [`final/linux/SHA256SUMS.txt`](linux/SHA256SUMS.txt). Combined checksum files for CI-built assets are attached to the same release when the [Release builds](../.github/workflows/release.yml) workflow finishes.

## Supported platforms (project)

| Surface | macOS | Windows | Linux |
| --- | --- | --- | --- |
| Flutter GUI (`app/`) | Yes | Yes | No |
| CLI (`packages/usb_iso_cli`) | Yes | Yes | Best-effort |

## What this environment could build

This Cloud Agent runs on **Linux x64**. Dart AOT can cross-compile other **Linux** architectures from that host, but **not** Windows or macOS executables. Flutter desktop apps also require a native macOS or Windows runner.

- **Shipped now:** Linux CLI packages (x64, arm64, arm) on the `v1.3.1` release.
- **Shipped via CI after merge / tag workflow:** Windows CLI + GUI, macOS CLI + GUI (see `.github/workflows/release.yml`).
- Until those CI assets appear, build on a Windows or macOS machine:

```bash
# CLI
./scripts/build_release_cli.sh

# GUI (macOS or Windows host with Flutter)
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

**Windows / macOS**

Download the matching zip/tarball from the release page, extract, and run the CLI elevated (Windows Administrator / macOS password or authopen prompts as documented in the root README). For the GUI, launch `USBISOMount.exe` (Windows) or `USB ISO Mount.app` (macOS).

## Layout in this folder

```
final/
  DOWNLOADS.md          # this file
  linux/                # checksums + notes for Linux CLI
  windows/              # notes for Windows CLI + GUI
  macos/                # notes for macOS CLI + GUI
```

Large binaries stay on the GitHub Release; this tree documents what to download and how it was produced.
