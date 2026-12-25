#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERSION="$(awk -F': ' '/^Version:/ {print $2}' "$ROOT_DIR/DEBIAN/control")"
PACKAGE="$(awk -F': ' '/^Package:/ {print $2}' "$ROOT_DIR/DEBIAN/control")"

if ! command -v rpmbuild >/dev/null 2>&1; then
  echo "Error: rpmbuild no está instalado. En Debian/Ubuntu instala el paquete 'rpm'; en Fedora instala 'rpm-build'." >&2
  exit 1
fi

RPM_TOPDIR="$(mktemp -d)"
trap 'rm -rf "$RPM_TOPDIR"' EXIT
export RPM_TOPDIR

mkdir -p "$RPM_TOPDIR"/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS} "$ROOT_DIR/dist"

rpmbuild -bb \
  --define "_topdir $RPM_TOPDIR" \
  --define "pkg_version $VERSION" \
  --define "src_root $ROOT_DIR" \
  "$ROOT_DIR/packaging/gemini-desktop.spec"

RPM_FILE="$(find "$RPM_TOPDIR/RPMS" -type f -name "${PACKAGE}-${VERSION}-*.rpm" | head -n1)"
if [[ -z "$RPM_FILE" ]]; then
  echo "Error: no se encontró el archivo RPM generado." >&2
  exit 1
fi

OUT_FILE="$ROOT_DIR/dist/$(basename "$RPM_FILE")"
cp -f "$RPM_FILE" "$OUT_FILE"
echo "Paquete RPM generado en: $OUT_FILE"
