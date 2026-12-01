#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0
# Safer DKMS remover. Supports --dry-run and only removes validated package paths.
set -euo pipefail
DRY_RUN=0
case "${1:-}" in
  "") ;;
  --dry-run) DRY_RUN=1 ;;
  -h|--help) echo "Usage: sudo $0 [--dry-run]"; exit 0 ;;
  *) echo "error: unknown option: $1" >&2; exit 2 ;;
esac
if [[ ${EUID} -ne 0 && $DRY_RUN -eq 0 ]]; then echo "error: run as root (or use --dry-run)" >&2; exit 1; fi
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
cd -- "$SCRIPT_DIR"
[[ -f dkms.conf ]] || { echo "error: dkms.conf not found" >&2; exit 1; }
PKG_NAME="$(awk -F'"' '/^PACKAGE_NAME=/{print $2; exit}' dkms.conf)"
MOD_NAME="$(awk -F'"' '/^BUILT_MODULE_NAME\[0\]=/{print $2; exit}' dkms.conf)"
[[ "$PKG_NAME" =~ ^[A-Za-z0-9+_.-]+$ ]] || { echo "error: unsafe PACKAGE_NAME in dkms.conf" >&2; exit 1; }
[[ -z "$MOD_NAME" || "$MOD_NAME" =~ ^[A-Za-z0-9_+-]+$ ]] || { echo "error: unsafe module name" >&2; exit 1; }
run() { if [[ $DRY_RUN -eq 1 ]]; then printf '[dry-run]'; printf ' %q' "$@"; printf '\n'; else "$@"; fi; }
dkms_versions() {
  command -v dkms >/dev/null 2>&1 || return 0
  dkms status -m "$PKG_NAME" 2>/dev/null | awk -v p="$PKG_NAME" '
    index($0, p "/") == 1 { s=substr($0, length(p)+2); sub(/,.*/, "", s); sub(/:.*/, "", s); if (s != "") print s; next }
    index($0, p ",") == 1 { s=substr($0, length(p)+2); sub(/,.*/, "", s); sub(/:.*/, "", s); if (s != "") print s }
  ' | sort -u || true
}
echo "==> Removing ${PKG_NAME}$([[ $DRY_RUN -eq 1 ]] && echo ' (dry-run)' || true)"
if [[ -n "$MOD_NAME" && -d "/sys/module/${MOD_NAME}" ]]; then
  run modprobe -r "$MOD_NAME" || run rmmod "$MOD_NAME" || true
fi
while IFS= read -r ver; do
  [[ -n "$ver" && "$ver" =~ ^[A-Za-z0-9+_.-]+$ ]] || continue
  run dkms remove -m "$PKG_NAME" -v "$ver" --all || true
done < <(dkms_versions)
# Keep /usr/src source trees as recovery/rollback copies. DKMS removal
# unregisters installed builds; it does not require deleting these sources.
if command -v depmod >/dev/null 2>&1; then run depmod -a; fi
[[ $DRY_RUN -eq 1 ]] && echo "Dry-run complete; no filesystem or DKMS changes were made." || echo "Done."
