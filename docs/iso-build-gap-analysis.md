# ISO build infrastructure gap analysis

**Audit date:** 2026-12-30  
**Target:** Luno OS, Debian 13 (Trixie), amd64  
**Source baseline:** Gleam OS snapshot `e60b2149698d032547bd37c8c8ea71458a58a382`

## Executive finding

The public Gleam source snapshot imported into Luno does not contain a complete ISO build configuration. The same is true of the public upstream repository tree and its published `v1.2.8` source tree checked during this audit. Therefore, there are no original `iso/config` files available in those public trees to copy back into Luno.

The published Gleam ISO is a release artifact, not a substitute for its reproducible build inputs. It must not be unpacked and treated as a trusted source tree for Luno.

## Concrete blockers

1. **No live-build or equivalent image configuration is tracked.** There is no `iso/`, `config/`, `auto/config`, package-list, hook, installer-preseed, bootloader-theme or image-build workflow in the imported source tree.
2. **The inherited fast builder is environment-bound.** `scripts/wsl-fast-iso.sh` assumes pre-existing paths under `/mnt/d/cutefish-flow` and `/root/trixie-builder`, an initialized bootloader tree and an `isohdpfx.bin`. It synchronizes with `rsync --delete` and can modify a prepared chroot. It is not safe to run unchanged in CI or on a developer's workstation.
3. **The native build script has missing inputs.** `scripts/build-all-binaries.sh` expects a top-level `protocols/` directory containing three Cutefish Wayland protocol XML files. Those files are not tracked in the imported tree. It also hardcodes the old WSL and chroot paths.
4. **The Makefile is not the complete native build.** `src/Makefile` builds eight GTK/GIO programs. The inherited full build script compiles eleven binaries and also needs Wayland client, EGL/GLES and mpv development dependencies plus the missing protocol XML files.
5. **The system overlay is not a complete root filesystem.** `system/` contains selected configuration, helper scripts and integration files; it does not define the full desktop package set, package repository revisions, dependency closure, installer, or boot image.

## Safety decision

Do not run `scripts/wsl-fast-iso.sh` as-is. Do not add a CI job that merely invokes it. Do not publish a bootable ISO until the missing inputs and package provenance are resolved.

## Recovery plan

1. Recover the exact missing protocol XML files and identify their upstream revisions and licenses.
2. Obtain the original ISO configuration and package manifests from the project maintainer or another verifiable source, if they exist. The public source tree alone does not provide them.
3. Reconcile the configuration with the imported source commit; do not silently substitute a newer Gleam release.
4. Rebuild the old environment-specific scripts as a clean, disposable Debian 13 build pipeline. Preserve the original runtime commands, paths, package identifiers and services.
5. Add explicit installer, UEFI/BIOS boot, Secure Boot, firmware, package repository and signing decisions.
6. Add CI build and artifact publication only after the configuration can build from a clean checkout.
7. Test the ISO in disposable UEFI and BIOS virtual machines, then test installer, first boot, networking, updates and recovery. Physical laptop testing comes after those gates.

## Evidence boundaries

- Repository tree inspection establishes that the listed files are absent from the public source trees inspected; it does not prove that no private or offline build configuration exists.
- The existence of a published Gleam ISO proves that an ISO was produced, not that the public source snapshot contains all inputs needed to reproduce it.
- No Luno ISO build has been started or claimed by this audit.
