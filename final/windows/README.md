# Windows production artifacts

**Supported products:** Flutter GUI (`USBISOMount`) and CLI (`usb_iso.exe`).

## Downloads

Assets are attached to [release v1.3.1](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.1) after the Windows CI jobs finish:

| Product | Expected asset |
| --- | --- |
| CLI | [usb_iso-1.3.1-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-windows-x64.zip) |
| GUI | [usb_iso_mount-0.1.0-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso_mount-0.1.0-windows-x64.zip) |

These cannot be produced on the Linux Cloud Agent host (Dart AOT and Flutter desktop require a Windows runner). Use [`.github/workflows/release.yml`](../../.github/workflows/release.yml) or build locally:

```powershell
# CLI
bash ./scripts/build_release_cli.sh

# GUI (Flutter on PATH)
bash ./scripts/build_release_app.sh
```

Run writers from an elevated (Administrator) session.
