#!/usr/bin/env bash
set -euo pipefail

ISO="${1:?Usage: verify-iso.sh path/to/luno.iso}"
[[ -s "$ISO" ]] || { echo "ISO is missing or empty: $ISO" >&2; exit 1; }
file "$ISO" | grep -qi 'ISO 9660' || { file "$ISO"; echo "Not an ISO 9660 image." >&2; exit 1; }

REPORT="$(xorriso -indev "$ISO" -report_el_torito plain 2>&1)"
printf '%s\\n' "$REPORT"

# xorriso reports entries as "El Torito boot img", not "El Torito image".
# Check the platform labels explicitly so both firmware paths are required.
grep -Eq 'El Torito boot img[[:space:]]*:[[:space:]]*[0-9]+[[:space:]]+BIOS' <<<"$REPORT" || {
    echo "BIOS El Torito boot entry is missing." >&2
    exit 1
}
grep -Eq 'El Torito boot img[[:space:]]*:[[:space:]]*[0-9]+[[:space:]]+UEFI' <<<"$REPORT" || {
    echo "UEFI El Torito boot entry is missing." >&2
    exit 1
}

CONTENTS="$(xorriso -indev "$ISO" -ls /live 2>&1)"
printf '%s\\n' "$CONTENTS"
grep -q 'filesystem.squashfs' <<<"$CONTENTS" || {
    echo "Live filesystem is missing from the ISO." >&2
    exit 1
}

sha256sum "$ISO"
echo "ISO structure checks passed (BIOS/UEFI boot entries and live filesystem present)."
