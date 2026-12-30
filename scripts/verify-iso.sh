#!/usr/bin/env bash
set -euo pipefail
ISO="${1:?Usage: verify-iso.sh path/to/luno.iso}"
[[ -s "$ISO" ]] || { echo "ISO is missing or empty: $ISO" >&2; exit 1; }
file "$ISO" | grep -qi 'ISO 9660' || { file "$ISO"; echo "Not an ISO 9660 image." >&2; exit 1; }
REPORT="$(xorriso -indev "$ISO" -report_el_torito plain 2>&1)"
printf '%s\n' "$REPORT"
COUNT="$(printf '%s\n' "$REPORT" | grep -c 'El Torito image' || true)"
if [[ "$COUNT" -lt 2 ]]; then
    echo "Expected hybrid BIOS + UEFI boot entries; found $COUNT." >&2
    exit 1
fi
CONTENTS="$(xorriso -indev "$ISO" -ls /live 2>&1)"
printf '%s\n' "$CONTENTS"
printf '%s\n' "$CONTENTS" | grep -q 'filesystem.squashfs' || {
    echo "Live filesystem is missing from the ISO." >&2
    exit 1
}
sha256sum "$ISO"
echo "ISO structure checks passed (BIOS/UEFI boot entries and live filesystem present)."
