# ISO build recovery and status

**Audit date:** 2026-12-30  
**Target:** Luno OS, Debian 13 (Trixie), amd64  
**Imported source baseline:** Gleam OS snapshot `e60b2149698d032547bd37c8c8ea71458a58a382`

## What was recovered

The imported Gleam source tree did not contain its original `iso/config` directory or an ISO workflow. A separate public Cutefish packaging repository and the published Debian 13 Cutefish ISO package manifest provided a verifiable build baseline.

- The three required Wayland protocol XML files are now in `protocols/`, sourced from Cutefish compositor commit `1140e1204f21f9ba75d1221a5c87db1da2d8cf66` (2026-12-25).
- The published package manifest for `cutefish-1.0-nightly-20261227-2226-amd64` records compositor revision `1140e12` and toolkit revision `6c8e76b`, matching the recovered protocol generation.
- Exact Cutefish package versions are pinned in `iso/config/package-lists/cutefish-pinned.list.chroot`. Three packages absent from the upstream APT index (toolkit, terminal and video player) are rebuilt from pinned source commits and staged as local `.deb` files in `iso/config/packages.chroot`; they are intentionally not requested as remote version pins.
- The live-build configuration includes the Cutefish desktop, display manager, original installer package, firmware, BIOS/UEFI bootloader packages, and Debian 13 package lists.
- Missing Luno service-unit definitions and desktop launchers have been added. Their behavior still requires boot testing.

## Build infrastructure now in the repository

- `iso/build.sh`: clean Debian 13 amd64 live-build process; stages the system overlay, compiles all eleven native utilities, creates Luno logo and static wallpaper assets, and builds a hybrid ISO.
- `scripts/verify-iso.sh`: checks ISO format, BIOS/UEFI El Torito entries, and the live SquashFS filesystem.
- `.github/workflows/iso.yml`: automatic build on relevant pushes and pull requests, plus manual dispatch; uploads ISO, checksum and package manifest as a GitHub Actions artifact.
- The inherited WSL builder is not used.

## Current validation status

- **Native source build:** PASS — all eleven native utilities compiled and linked in GitHub Actions run [52651887078](https://github.com/Tifebot/Luno-os/actions/runs/52651887078). This check ran on the hosted runner; the ISO build separately compiles them inside Debian 13.
- **Debian 13 ISO build:** NOT YET PASSED. Earlier run [52653493504](https://github.com/Tifebot/Luno-os/actions/runs/52653493504) failed because three locally rebuilt Cutefish packages were also requested as unavailable remote APT versions. The package list now omits those three remote version requests because their exact-version `.deb` files are built locally and staged before `lb build`. ISO workflow cancellation has been disabled for in-progress builds. Fresh validation is running in [workflow run 52654834818](https://github.com/Tifebot/Luno-os/actions/runs/52654834818).
- **ISO boot and installer:** NOT TESTED.
- **Physical laptop compatibility:** NOT TESTED.

## Known limitations and safety boundaries

- The source snapshot does not contain the original 4K live-video wallpaper files. The build stages Luno static wallpapers only; video wallpaper support must not be claimed as verified.
- The original Gleam OTA URL and signing public key are excluded from the image. Luno OTA updates remain disabled until Luno has its own release-signing key and signed publishing workflow.
- The initial image targets amd64 only.
- The inherited installer implementation is retained through the pinned `cutefish-installer` package. Its behavior must be tested in a disposable VM before the ISO is offered for laptop installation.
- The systemd units added during recovery are reconstructed from the existing scripts and references; their activation and runtime behavior are not yet proven.

## Remaining gates

1. Complete the clean Debian 13 ISO build and resolve any package, hook or boot-image failures.
2. Verify the uploaded ISO checksum and package manifest.
3. Boot the image in disposable UEFI and legacy-BIOS virtual machines.
4. Test the installer on disposable virtual disks, then first boot, networking, display manager, desktop services, Store, updater-disabled behavior and recovery.
5. Review remaining user-visible branding and feature gaps.
6. Only after those gates, consider physical laptop testing.

A successful compile is not an ISO. A successful ISO build is not proof that the installer or hardware works.
