#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERSION="$(awk -F': ' '/^Version:/ {print $2}' "$ROOT_DIR/DEBIAN/control")"
PACKAGE="$(awk -F': ' '/^Package:/ {print $2}' "$ROOT_DIR/DEBIAN/control")"
ARCH="$(awk -F': ' '/^Architecture:/ {print $2}' "$ROOT_DIR/DEBIAN/control")"

BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT

mkdir -p "$ROOT_DIR/dist"
cp -a "$ROOT_DIR/DEBIAN" "$BUILD_DIR/"
cp -a "$ROOT_DIR/usr" "$BUILD_DIR/"

chmod 755 "$BUILD_DIR/DEBIAN/postinst"
chmod 755 "$BUILD_DIR/usr/bin/gemini-desktop"

OUT_FILE="$ROOT_DIR/dist/${PACKAGE}_${VERSION}_${ARCH}.deb"
dpkg-deb --build --root-owner-group "$BUILD_DIR" "$OUT_FILE"
echo "Paquete generado en: $OUT_FILE"
