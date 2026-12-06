# macOS production artifacts

**Supported products:** Flutter GUI (`USB ISO Mount.app`) and CLI (`usb_iso`).

## Downloads (arm64 — GitHub `macos-latest`)

| Product | Asset | SHA-256 |
| --- | --- | --- |
| CLI | [usb_iso-1.3.1-macos-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-macos-arm64.tar.gz) | `efa386eee6a925daad79245f9527972f0daaa7197f1dac1e2b38a18b48b0f2c8` |
| GUI | [usb_iso_mount-0.1.0-macos-arm64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso_mount-0.1.0-macos-arm64.zip) | `4c0d7c3d67b70f85b5573e898673841e8533f2803d7daaa44307af3b5ec9559b` |

Intel Macs: run the release workflow on an `macos-13`/`x64` runner, or build locally with `./scripts/build_release_*.sh`.

Optional: `brew install wimlib` for large Windows installer WIMs.
