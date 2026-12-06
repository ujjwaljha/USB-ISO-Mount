#!/usr/bin/env bash
# Build production Flutter desktop app for the host OS (macOS or Windows).
# Linux has no Flutter desktop target in this project.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP="$ROOT/app"
OUT_DIR="${OUT_DIR:-$ROOT/build/release}"
VERSION="$(
  sed -n 's/^version:[[:space:]]*\([0-9.]*\).*/\1/p' "$APP/pubspec.yaml" | head -1
)"

if ! command -v flutter >/dev/null; then
  echo "flutter not found on PATH. Install Flutter with desktop support." >&2
  exit 1
fi

mkdir -p "$OUT_DIR"
cd "$APP"
flutter pub get

os="$(uname -s | tr '[:upper:]' '[:lower:]')"
arch="$(uname -m)"
case "$arch" in
  x86_64|amd64) host_arch=x64 ;;
  aarch64|arm64) host_arch=arm64 ;;
  *) host_arch="$arch" ;;
esac

case "$os" in
  darwin*|macos*)
    flutter build macos --release
    app_path="build/macos/Build/Products/Release/usb_iso_mount.app"
    if [[ ! -d "$app_path" ]]; then
      # Flutter may use the pubspec name or a display name for the .app bundle.
      app_path="$(find build/macos/Build/Products/Release -maxdepth 1 -name '*.app' | head -1)"
    fi
    if [[ -z "$app_path" || ! -d "$app_path" ]]; then
      echo "macOS .app not found under build/macos/Build/Products/Release" >&2
      exit 1
    fi
    stage="usb_iso_mount-${VERSION}-macos-${host_arch}"
    rm -rf "$OUT_DIR/$stage" "$OUT_DIR/${stage}.zip"
    mkdir -p "$OUT_DIR/$stage"
    cp -R "$app_path" "$OUT_DIR/$stage/"
    (
      cd "$OUT_DIR"
      ditto -c -k --sequesterRsrc --keepParent "$stage" "${stage}.zip" 2>/dev/null \
        || zip -r "${stage}.zip" "$stage"
    )
    echo "Wrote $OUT_DIR/${stage}.zip"
    ;;
  mingw*|msys*|cygwin*|windows_nt*|windows*)
    flutter build windows --release
    runner="build/windows/x64/runner/Release"
    if [[ ! -d "$runner" ]]; then
      runner="$(find build/windows -type d -path '*/runner/Release' | head -1)"
    fi
    if [[ -z "$runner" || ! -d "$runner" ]]; then
      echo "Windows Release folder not found under build/windows" >&2
      exit 1
    fi
    stage="usb_iso_mount-${VERSION}-windows-x64"
    rm -rf "$OUT_DIR/$stage" "$OUT_DIR/${stage}.zip"
    mkdir -p "$OUT_DIR/$stage"
    cp -R "$runner/." "$OUT_DIR/$stage/"
    (
      cd "$OUT_DIR"
      if command -v powershell.exe >/dev/null; then
        powershell.exe -NoProfile -Command "Compress-Archive -Path '$stage' -DestinationPath '${stage}.zip' -Force"
      else
        zip -r "${stage}.zip" "$stage"
      fi
    )
    echo "Wrote $OUT_DIR/${stage}.zip"
    ;;
  *)
    echo "Flutter GUI builds are supported on macOS and Windows only (host OS: $os)." >&2
    exit 1
    ;;
esac

echo "Release app artifacts in $OUT_DIR"
