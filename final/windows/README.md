# Windows production artifacts

**Supported products:** Flutter GUI (`USBISOMount`) and CLI (`usb_iso.exe`).

## Downloads

| Product | Asset | SHA-256 |
| --- | --- | --- |
| CLI | [usb_iso-1.3.1-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-windows-x64.zip) | `93880d6c25be7e39cbed4188756b3a473909cf2abcb5ad208f65fdf8a9494625` |
| GUI | [usb_iso_mount-0.1.0-windows-x64.zip](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso_mount-0.1.0-windows-x64.zip) | `82590f4f7d84060266660a9109a427766cc10c851872dc27a79197102479a693` |

Built on GitHub Actions (`windows-2022`). Local rebuild:

```powershell
bash ./scripts/build_release_cli.sh
bash ./scripts/build_release_app.sh
```

Run writers from an elevated (Administrator) session.
