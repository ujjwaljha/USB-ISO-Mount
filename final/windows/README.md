# Windows production artifacts

**Supported products:** Flutter GUI (`USBISOMount`) and CLI (`usb_iso.exe`).

## Downloads (v1.3.2)

| Product | Asset |
| --- | --- |
| CLI | [usb_iso-1.3.2-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso-1.3.2-windows-x64.zip) |
| GUI | [usb_iso_mount-0.1.1-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.2/usb_iso_mount-0.1.1-windows-x64.zip) |

Checksums: see `SHA256SUMS-windows-*.txt` on the [release](https://github.com/ujjwaljha/USB-ISO-Mount/releases/tag/v1.3.2).

Built on GitHub Actions (`windows-2022`). Local rebuild:

```powershell
bash ./scripts/build_release_cli.sh
bash ./scripts/build_release_app.sh
```

Run writers from an elevated (Administrator) session.
