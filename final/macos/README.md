# macOS production artifacts

**Supported products:** Flutter GUI (`USB ISO Mount.app`) and CLI (`usb_iso`).

## Downloads (v1.3.2, arm64)

| Product | Asset |
| --- | --- |
| CLI | [usb_iso-1.3.2-macos-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso-1.3.2-macos-arm64.tar.gz) |
| GUI | [usb_iso_mount-0.1.1-macos-arm64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso_mount-0.1.1-macos-arm64.zip) |

Checksums: see `SHA256SUMS-macos-*.txt` on the [release](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.2).

**v1.3.2** fixes raw Linux/hybrid ISO writes that finished copying but then failed with `F_FULLFSYNC` / `ENOTTY` on the authopen disk FD.

Intel Macs: build locally with `./scripts/build_release_*.sh`, or extend CI with an Intel runner.

Optional: `brew install wimlib` for large Windows installer WIMs.
