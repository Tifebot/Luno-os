#!/usr/bin/env bash
set -euo pipefail

if [[ "$EUID" -ne 0 ]]; then
    echo "Run this script as root (the CI builder uses a Debian Trixie container)." >&2
    exit 1
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ISO_DIR="$ROOT/iso"
INC="$ISO_DIR/config/includes.chroot"
ARCH="$(dpkg --print-architecture)"
NAME="${1:-luno-os-0.1.0-dev-amd64}"

if [[ "$ARCH" != "amd64" ]]; then
    echo "Only amd64 is currently supported; got $ARCH." >&2
    exit 1
fi

for required in \
    "$ROOT/protocols/cutefish-shell-v1.xml" \
    "$ROOT/protocols/cutefish-surface-blur-v1.xml" \
    "$ROOT/protocols/cutefish-window-hints-v1.xml" \
    "$ROOT/assets/luno-app-icon.svg" \
    "$ROOT/assets/luno-wallpaper.svg" \
    "$ROOT/assets/luno-wallpaper-light.svg"; do
    [[ -s "$required" ]] || { echo "Missing required build input: $required" >&2; exit 1; }
done

command -v lb >/dev/null
command -v rsvg-convert >/dev/null

mkdir -p "$INC"
cp -a "$ROOT/system/." "$INC/"

# Never ship the upstream Gleam signing key or update endpoint in a Luno image.
rm -f "$INC/etc/gleam/release-signing.pub"
printf 'UPDATE_URL=\n' > "$INC/etc/gleam/update.conf"
printf '0.1.0-dev\n' > "$INC/etc/gleam/version"

# Stage Luno identity and static wallpapers at the paths used by the inherited UI.
install -D -m 0644 "$ROOT/assets/luno-app-icon.svg" "$INC/usr/share/pixmaps/luno.svg"
install -D -m 0644 "$ROOT/assets/luno-app-icon.svg" "$INC/usr/share/icons/hicolor/scalable/apps/luno.svg"
install -D -m 0644 "$ROOT/assets/luno-mark.svg" "$INC/usr/share/luno/luno-mark.svg"
install -D -m 0644 "$ROOT/assets/luno-wallpaper.svg" "$INC/usr/share/luno/wallpaper-dark.svg"
install -D -m 0644 "$ROOT/assets/luno-wallpaper-light.svg" "$INC/usr/share/luno/wallpaper-light.svg"

mkdir -p "$INC/usr/share/gleam/thumbs" "$INC/usr/share/backgrounds/cutefishos"
rsvg-convert -w 512 -h 512 -o "$INC/usr/share/gleam/gleam-logo.png" "$ROOT/assets/luno-app-icon.svg"
rsvg-convert -w 1920 -h 1080 -o "$INC/usr/share/backgrounds/cutefishos/gleam-dark.png" "$ROOT/assets/luno-wallpaper.svg"
rsvg-convert -w 1920 -h 1080 -o "$INC/usr/share/backgrounds/cutefishos/gleam-light.png" "$ROOT/assets/luno-wallpaper-light.svg"
rsvg-convert -w 480 -h 270 -o "$INC/usr/share/gleam/gleam-dark-thumb.png" "$ROOT/assets/luno-wallpaper.svg"
rsvg-convert -w 480 -h 270 -o "$INC/usr/share/gleam/gleam-light-thumb.png" "$ROOT/assets/luno-wallpaper-light.svg"

mkdir -p "$INC/usr/share/plymouth/themes/cutefish-logo"
cp -f "$INC/usr/share/gleam/gleam-logo.png" "$INC/usr/share/plymouth/themes/cutefish-logo/logo.png"

# Compile every native utility against Debian 13 development libraries.
make -C "$ROOT/src" clean
make -C "$ROOT/src" check
install -d "$INC/usr/libexec/cutefish-compat"
for binary in \
    gleamd cf-spotlight-ui gleam-wallpaper-daemon gleam-wallpaper-ui \
    gleam-glass-ui gleam-store-ui gleam-update-ui gleam-webapps-ui \
    gleam-boot-ui gleam-bench-ui gleam-welcome-ui; do
    install -m 0755 "$ROOT/src/$binary" "$INC/usr/libexec/cutefish-compat/$binary"
done
make -C "$ROOT/src" clean

# Three packages in the published desktop manifest are no longer indexed by
# the upstream APT repository. Rebuild their exact source revisions locally.
bash "$ROOT/scripts/build-cutefish-packages.sh"

# Restore executable bits lost by text-file creation APIs and enforce sudoers mode.
find "$INC/usr/bin" -type f -exec chmod 0755 {} +
find "$INC/usr/libexec/cutefish-compat" -type f -exec chmod 0755 {} +
chmod 0644 "$INC/usr/libexec/cutefish-compat/common.sh"
find "$INC/etc/initramfs-tools/hooks" -type f -exec chmod 0755 {} + 2>/dev/null || true
find "$INC/usr/lib/systemd/system-sleep" -type f -exec chmod 0755 {} + 2>/dev/null || true
[[ ! -f "$INC/etc/sudoers.d/10-gleam-pwfeedback" ]] || chmod 0440 "$INC/etc/sudoers.d/10-gleam-pwfeedback"
[[ ! -d "$INC/etc/sudoers.d" ]] || chmod 0750 "$INC/etc/sudoers.d"
chmod 0755 "$ISO_DIR"/config/hooks/normal/*.hook.chroot
chmod 0755 "$ISO_DIR/config/includes.chroot/usr/lib/live/config/0086-cutefish-dm"

cd "$ISO_DIR"
lb clean --purge || true
lb config \
    --mode debian \
    --distribution trixie \
    --architecture "$ARCH" \
    --binary-image iso-hybrid \
    --archive-areas "main contrib non-free non-free-firmware" \
    --apt-recommends false \
    --debootstrap-options "--include=ca-certificates" \
    --bootappend-live "boot=live components quiet loglevel=3 splash plymouth.force-scale=1 username=luno hostname=luno nouveau.atomic=1"

lb build

ISO="live-image-$ARCH.hybrid.iso"
if [[ ! -s "$ISO" ]]; then
    echo "Expected ISO was not produced: $ISO" >&2
    exit 1
fi

mv "$ISO" "$NAME.iso"
if [[ -f "live-image-$ARCH.packages" ]]; then
    mv "live-image-$ARCH.packages" "$NAME.packages"
fi

echo "Built $NAME.iso"
