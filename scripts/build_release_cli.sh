#!/usr/bin/env bash
# Build production (AOT) usb_iso CLI binaries.
# On Linux hosts: builds linux-x64 (native) and optionally linux-arm64 / linux-arm.
# On Windows / macOS hosts: builds the native CLI for that OS (used by CI).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CLI="$ROOT/packages/usb_iso_cli"
VERSION="$(
  sed -n 's/^version:[[:space:]]*\([0-9.]*\).*/\1/p' "$CLI/pubspec.yaml" | head -1
)"
OUT_DIR="${OUT_DIR:-$ROOT/build/release}"
CROSS_LINUX="${CROSS_LINUX:-1}"

if ! command -v dart >/dev/null; then
  echo "dart not found on PATH. Install the Dart SDK (>= 3.11)." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
cd "$CLI"
dart pub get

os="$(uname -s | tr '[:upper:]' '[:lower:]')"
arch="$(uname -m)"
case "$arch" in
  x86_64|amd64) host_arch=x64 ;;
  aarch64|arm64) host_arch=arm64 ;;
  armv7l|armv6l) host_arch=arm ;;
  *) host_arch="$arch" ;;
esac

build_one() {
  local target_os="$1" target_arch="$2" binary_name="$3"
  local out="$OUT_DIR/$binary_name"
  echo "Compiling $binary_name (os=$target_os arch=$target_arch)…"
  if [[ "$target_os" == "host" ]]; then
    dart compile exe bin/usb_iso_cli.dart -o "$out"
  else
    dart compile exe \
      --target-os="$target_os" \
      --target-arch="$target_arch" \
      bin/usb_iso_cli.dart -o "$out"
  fi
  chmod +x "$out" 2>/dev/null || true
}

package_linux() {
  local target_arch="$1" binary="$2"
  local stage="usb_iso-${VERSION}-linux-${target_arch}"
  local dir="$OUT_DIR/$stage"
  rm -rf "$dir"
  mkdir -p "$dir"
  cp "$binary" "$dir/usb_iso"
  chmod +x "$dir/usb_iso"
  cat > "$dir/README.txt" <<EOF
USB ISO Mount CLI ${VERSION} (Linux ${target_arch})

Production AOT build of packages/usb_iso_cli.

Usage:
  chmod +x usb_iso
  ./usb_iso list
  sudo ./usb_iso make --iso /path/to.iso --disk sdX --yes

Requires: Linux with glibc. Optional tools: wimtools (large Windows WIMs),
parted, dosfstools, exfatprogs (multiboot).

Source: https://github.com/ujjwaljha/USB-ISO-Mount
EOF
  tar -C "$OUT_DIR" -czf "$OUT_DIR/${stage}.tar.gz" "$stage"
  echo "Wrote $OUT_DIR/${stage}.tar.gz"
}

case "$os" in
  linux*)
    build_one host "$host_arch" "usb_iso-linux-${host_arch}"
    package_linux "$host_arch" "$OUT_DIR/usb_iso-linux-${host_arch}"
    if [[ "$CROSS_LINUX" == "1" ]]; then
      for cross_arch in x64 arm64 arm; do
        if [[ "$cross_arch" == "$host_arch" ]]; then
          continue
        fi
        if dart compile exe --target-os=linux --target-arch="$cross_arch" \
            bin/usb_iso_cli.dart -o "$OUT_DIR/usb_iso-linux-${cross_arch}"; then
          package_linux "$cross_arch" "$OUT_DIR/usb_iso-linux-${cross_arch}"
        else
          echo "Skipping linux-${cross_arch} (unsupported by this Dart SDK)." >&2
        fi
      done
    fi
    ;;
  darwin*|macos*)
    build_one host "$host_arch" "usb_iso-macos-${host_arch}"
    stage="usb_iso-${VERSION}-macos-${host_arch}"
    dir="$OUT_DIR/$stage"
    rm -rf "$dir"
    mkdir -p "$dir"
    cp "$OUT_DIR/usb_iso-macos-${host_arch}" "$dir/usb_iso"
    chmod +x "$dir/usb_iso"
    cat > "$dir/README.txt" <<EOF
USB ISO Mount CLI ${VERSION} (macOS ${host_arch})

Production AOT build of packages/usb_iso_cli.

Usage:
  chmod +x usb_iso
  ./usb_iso list
  ./usb_iso make --iso ~/Downloads/Win11.iso --disk diskN --yes

Optional: brew install wimlib (large Windows WIMs).

Source: https://github.com/ujjwaljha/USB-ISO-Mount
EOF
    tar -C "$OUT_DIR" -czf "$OUT_DIR/${stage}.tar.gz" "$stage"
    echo "Wrote $OUT_DIR/${stage}.tar.gz"
    ;;
  mingw*|msys*|cygwin*|windows*)
    build_one host x64 "usb_iso-windows-x64.exe"
    stage="usb_iso-${VERSION}-windows-x64"
    dir="$OUT_DIR/$stage"
    rm -rf "$dir"
    mkdir -p "$dir"
    cp "$OUT_DIR/usb_iso-windows-x64.exe" "$dir/usb_iso.exe"
    cat > "$dir/README.txt" <<EOF
USB ISO Mount CLI ${VERSION} (Windows x64)

Production AOT build of packages/usb_iso_cli.

Run from an Administrator PowerShell / cmd when writing a USB:

  .\\usb_iso.exe list
  .\\usb_iso.exe make --iso C:\\iso\\Win11.iso --disk 2 --yes

Source: https://github.com/ujjwaljha/USB-ISO-Mount
EOF
    (
      cd "$OUT_DIR"
      if command -v zip >/dev/null; then
        zip -r "${stage}.zip" "$stage"
      else
        tar -czf "${stage}.tar.gz" "$stage"
      fi
    )
    echo "Wrote Windows CLI package under $OUT_DIR"
    ;;
  *)
    echo "Unsupported host OS: $os" >&2
    exit 1
    ;;
esac

(
  cd "$OUT_DIR"
  shopt -s nullglob
  files=(usb_iso-${VERSION}-*.tar.gz usb_iso-${VERSION}-*.zip)
  if [[ ${#files[@]} -gt 0 ]]; then
    if command -v sha256sum >/dev/null; then
      sha256sum "${files[@]}" | tee SHA256SUMS.txt
    else
      shasum -a 256 "${files[@]}" | tee SHA256SUMS.txt
    fi
  fi
)

echo "Release CLI artifacts in $OUT_DIR"
