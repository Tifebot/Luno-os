# Luno OS migration plan

This document is the change-control checklist for turning the imported Gleam OS source snapshot into Luno OS without breaking its integration points.

## Rules for every change

1. Work from the current `main` head and use small, reviewable commits.
2. Record the exact files and identifiers changed.
3. Search all callers, references, packaging rules, service units and install scripts before renaming an identifier.
4. Keep upstream copyright and license notices; provenance is not product branding.
5. Never claim a build, boot, installer, update or hardware test passed unless that test actually ran and its result was inspected.
6. Prefer compatibility aliases or migration logic when changing an installed path that may already exist on user systems.
7. Do not run imported install, post-update, bootloader or recovery scripts against a daily-use machine.

## Stage 0 — establish the baseline

- [x] Confirm the imported source snapshot and current `main` commit.
- [x] Identify the native C build entry point in `src/Makefile`.
- [x] Inspect the existing CI workflow and repository check.
- [ ] Run the existing CI and record its result.
- [ ] Inventory every tracked path and every text occurrence of upstream product branding.
- [ ] Map build/install outputs to their source files and runtime dependencies.

## Stage 1 — public identity

- [x] Introduce the Luno logo and brand guide.
- [x] Replace the README's upstream promotional links and unsupported product claims with a Luno project overview.
- [ ] Review website copy, screenshots, wallpapers, boot artwork and installer artwork.
- [ ] Keep source attribution and legal notices intact.

## Stage 2 — visible desktop branding

Audit and update user-visible application names, window titles, notifications, help output and first-run text. Do not rename executable paths in this stage unless the change is separately mapped and tested.

## Stage 3 — internal identifier migration

For each command, path, service, desktop file, config key and D-Bus name:

- inventory definitions and all references;
- identify upgrade and rollback implications;
- change producer and consumer together;
- add compatibility handling where needed;
- add static checks for missing references and stale product-facing names;
- build and test the affected component.

## Stage 4 — Store and app delivery

Audit the existing Store UI, backend, catalogue, APT/Flatpak integration, web-app handling, permissions and error reporting. Then define a Luno-controlled catalogue format and publishing workflow. Verify install, launch, update and uninstall flows with test packages before calling the Store production-ready.

## Stage 5 — system integration and release

Audit updater trust and signatures, package metadata, boot hooks, initramfs, installer, recovery and release automation. Test in disposable VMs first, then perform supervised hardware testing. Keep ISO build, boot, installation, upgrade and rollback as separate pass/fail checks.

## Current baseline observations

- The native C utility Makefile currently builds binaries with `gleam-*` names; those names are coupled to scripts and system integration.
- The repository CI currently checks required documents and compiles Python scripts. It does not compile the native C utilities or build an ISO.
- The Store source currently lives in `src/gleam-store-ui.c`; the launcher/backend lives under `system/usr/bin/`. The exact catalogue and package-source behaviour still require code-level audit.
- The imported updater and post-update scripts touch privileged system paths and must be treated as high-risk until reviewed.
