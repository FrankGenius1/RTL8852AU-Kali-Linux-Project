#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0
# Safer DKMS installer. Supports --dry-run; destructive cleanup is scoped to
# validated package/version paths under /usr/src.
set -euo pipefail

DRY_RUN=0
case "${1:-}" in
  "") ;;
  --dry-run) DRY_RUN=1 ;;
  -h|--help) echo "Usage: sudo $0 [--dry-run]"; exit 0 ;;
  *) echo "error: unknown option: $1" >&2; exit 2 ;;
esac

if [[ ${EUID} -ne 0 && $DRY_RUN -eq 0 ]]; then
  echo "error: run as root (or use --dry-run for a non-mutating preview)" >&2; exit 1
fi
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd -- "$SCRIPT_DIR"
[[ -f dkms.conf ]] || { echo "error: dkms.conf not found" >&2; exit 1; }
PKG_NAME="$(awk -F'"' '/^PACKAGE_NAME=/{print $2; exit}' dkms.conf)"
PKG_VER="$(awk -F'"' '/^PACKAGE_VERSION=/{print $2; exit}' dkms.conf)"
MOD_NAME="$(awk -F'"' '/^BUILT_MODULE_NAME\[0\]=/{print $2; exit}' dkms.conf)"
# Restrict metadata before using it in paths or commands.
[[ "$PKG_NAME" =~ ^[A-Za-z0-9+_.-]+$ && "$PKG_VER" =~ ^[A-Za-z0-9+_.-]+$ ]] || {
  echo "error: unsafe PACKAGE_NAME/PACKAGE_VERSION in dkms.conf" >&2; exit 1;
}
[[ -z "$MOD_NAME" || "$MOD_NAME" =~ ^[A-Za-z0-9_+-]+$ ]] || {
  echo "error: unsafe module name in dkms.conf" >&2; exit 1;
}
SRC_DIR="/usr/src/${PKG_NAME}-${PKG_VER}"
[[ "$SRC_DIR" == /usr/src/* && "$SRC_DIR" != /usr/src && "$SRC_DIR" != *"/../"* ]] || {
  echo "error: refusing unsafe source path: $SRC_DIR" >&2; exit 1;
}

# Parse DKMS status without interpolating package metadata into a sed regex.
dkms_versions() {
  dkms status -m "$PKG_NAME" 2>/dev/null | awk -v p="$PKG_NAME" '
    index($0, p "/") == 1 { s=substr($0, length(p)+2); sub(/,.*/, "", s); sub(/:.*/, "", s); if (s != "") print s; next }
    index($0, p ",") == 1 { s=substr($0, length(p)+2); sub(/,.*/, "", s); sub(/:.*/, "", s); if (s != "") print s }
  ' | sort -u || true
}
run() {
  if [[ $DRY_RUN -eq 1 ]]; then printf '[dry-run]'; printf ' %q' "$@"; printf '\n'; else "$@"; fi
}

printf '==> %s %s via DKMS%s\n' "$PKG_NAME" "$PKG_VER" "$([[ $DRY_RUN -eq 1 ]] && echo ' (dry-run)' || true)"
if [[ $DRY_RUN -eq 0 ]]; then
  for cmd in dkms make gcc tar; do command -v "$cmd" >/dev/null 2>&1 || { echo "error: '$cmd' not found" >&2; exit 1; }; done
  [[ -d "/lib/modules/$(uname -r)/build" ]] || { echo "error: kernel headers for $(uname -r) are missing" >&2; exit 1; }
fi
# Keep every previously registered version available for rollback. In
# particular, never remove an installed module before the replacement builds.
# If this exact version already exists, stop rather than deleting its source
# tree or DKMS registration implicitly.
if [[ -e "$SRC_DIR" || -L "$SRC_DIR" ]]; then
  echo "error: source path already exists: $SRC_DIR" >&2
  echo "       Existing DKMS/source data was left untouched." >&2
  echo "       Remove or archive that exact version manually before retrying." >&2
  exit 1
fi
run mkdir -p -- "$SRC_DIR"
if [[ $DRY_RUN -eq 0 ]]; then
  tar --exclude='./.git' --exclude='./.github' --exclude='./*.ko' \
      --exclude='./*.o' --exclude='./Module.symvers' --exclude='./modules.order' \
      -cf - . | tar -xf - -C "$SRC_DIR"
fi
run dkms add -m "$PKG_NAME" -v "$PKG_VER"
run dkms build -m "$PKG_NAME" -v "$PKG_VER"
run dkms install -m "$PKG_NAME" -v "$PKG_VER"
run depmod -a
if [[ -n "$MOD_NAME" ]]; then run modprobe "$MOD_NAME" || echo "warning: modprobe $MOD_NAME failed; unplug/replug the adapter and try again"; fi
[[ $DRY_RUN -eq 1 ]] && echo "Dry-run complete; no filesystem or DKMS changes were made." || echo "Done. Check with: dkms status"
