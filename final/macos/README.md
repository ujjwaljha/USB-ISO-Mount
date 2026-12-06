# macOS production artifacts

**Supported products:** Flutter GUI (`USB ISO Mount.app`) and CLI (`usb_iso`).

## Downloads

Assets are attached to [release v1.3.1](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.1) after the macOS CI jobs finish:

| Product | Expected asset pattern |
| --- | --- |
| CLI | `usb_iso-1.3.1-macos-arm64.tar.gz` or `usb_iso-1.3.1-macos-x64.tar.gz` |
| GUI | `usb_iso_mount-0.1.0-macos-arm64.zip` or `usb_iso_mount-0.1.0-macos-x64.zip` |

Browse the [release page](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.1) for the arch that matches your Mac.

These cannot be produced on the Linux Cloud Agent host (Dart AOT and Flutter desktop require a macOS runner). Use [`.github/workflows/release.yml`](../../.github/workflows/release.yml) or build locally:

```bash
./scripts/build_release_cli.sh
./scripts/build_release_app.sh
```

Optional: `brew install wimlib` for large Windows installer WIMs.
