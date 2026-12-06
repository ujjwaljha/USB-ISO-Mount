# Linux production artifacts

**Supported product:** CLI only (`usb_iso`). There is no Flutter Linux desktop target.

## Downloads

| Arch | Package | SHA-256 |
| --- | --- | --- |
| x64 | [usb_iso-1.3.1-linux-x64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-x64.tar.gz) | `86a9c121711ba8434ddac5e03cade66f7431eb26e3ed51c2bcecd0bc7600aff7` |
| arm64 | [usb_iso-1.3.1-linux-arm64.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-arm64.tar.gz) | `aa310a27e6db14fdd0fcd090800092d4cfb7f33609fee36c1efe80be49ae19e9` |
| arm | [usb_iso-1.3.1-linux-arm.tar.gz](https://github.com/ujjwaljha/USB-ISO-Mount/releases/download/v1.3.1/usb_iso-1.3.1-linux-arm.tar.gz) | `9e8636efbbbd4d33c63c5bba73873df71ec6d8c3a3c8cf85e428b4ef4434819d` |

See also [`SHA256SUMS.txt`](SHA256SUMS.txt).

## Build

```bash
./scripts/build_release_cli.sh
```

On a Linux host this produces AOT binaries under `build/release/` (native arch plus Dart-supported Linux cross-arches).
