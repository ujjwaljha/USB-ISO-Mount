# Downloads

Production builds for **USB ISO Mount**. Binaries are published as [GitHub Release](https://github.com/ujjwaljha/USB-ISO-Mount/releases) assets (not committed to git).

**Current release:** [v1.3.2](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.2)

v1.3.2 fixes macOS raw ISO write aborting after a successful copy when `F_FULLFSYNC` returns `ENOTTY` on the authopen disk FD.

| Platform | Product | Download |
| --- | --- | --- |
| Linux x64 | CLI (`usb_iso`) | [usb_iso-1.3.2-linux-x64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso-1.3.2-linux-x64.tar.gz) |
| Linux arm64 | CLI (`usb_iso`) | [usb_iso-1.3.2-linux-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso-1.3.2-linux-arm64.tar.gz) |
| Linux arm | CLI (`usb_iso`) | [usb_iso-1.3.2-linux-arm.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso-1.3.2-linux-arm.tar.gz) |
| Windows x64 | CLI (`usb_iso`) | [usb_iso-1.3.2-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso-1.3.2-windows-x64.zip) |
| Windows x64 | GUI (`USBISOMount`) | [usb_iso_mount-0.1.1-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso_mount-0.1.1-windows-x64.zip) |
| macOS arm64 | CLI (`usb_iso`) | [usb_iso-1.3.2-macos-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso-1.3.2-macos-arm64.tar.gz) |
| macOS arm64 | GUI (`USB ISO Mount.app`) | [usb_iso_mount-0.1.1-macos-arm64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso_mount-0.1.1-macos-arm64.zip) |

SHA-256 checksums ship with the release (`SHA256SUMS-*.txt`) and in [`final/linux/SHA256SUMS.txt`](linux/SHA256SUMS.txt) for Linux once the workflow finishes.

## Supported platforms (project)

| Surface | macOS | Windows | Linux |
| --- | --- | --- | --- |
| Flutter GUI (`app/`) | Yes | Yes | No |
| CLI (`packages/usb_iso_cli`) | Yes | Yes | Best-effort |

## How these were produced

| Artifact | Builder |
| --- | --- |
| Linux CLI (x64/arm64/arm) | Linux x64 host (`dart compile exe`, including Linux cross-arches) |
| Windows CLI + GUI | GitHub Actions `windows-2022` |
| macOS CLI + GUI (arm64) | GitHub Actions `macos-latest` |

There is **no Linux GUI** (project has no Flutter Linux desktop target). Intel Mac packages are not in this release; build locally with `./scripts/build_release_*.sh` on an Intel Mac, or extend the workflow with an `macos-13` runner.

## Quick start

**Linux CLI**

```bash
tar -xzf usb_iso-1.3.2-linux-x64.tar.gz
cd usb_iso-1.3.2-linux-x64
chmod +x usb_iso
./usb_iso list
sudo ./usb_iso make --iso /path/to.iso --disk sdX --yes
```

Optional packages: `wimtools`, `parted`, `dosfstools`, `exfatprogs`.

**Windows**

Extract the CLI or GUI zip. Run writers from an Administrator session (`USBISOMount.exe` already requests elevation).

**macOS**

Extract the CLI tarball or GUI zip. Optional: `brew install wimlib` for large Windows installer WIMs.

## Layout in this folder

```
final/
  DOWNLOADS.md          # this file
  linux/                # checksums + notes for Linux CLI
  windows/              # notes for Windows CLI + GUI
  macos/                # notes for macOS CLI + GUI
```

Large binaries stay on the GitHub Release; this tree documents what to download and how it was produced.
