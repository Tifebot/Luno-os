# Luno feature-parity register

**Goal:** Luno should preserve the useful capabilities of its Gleam OS source foundation while presenting them as Luno. Feature parity is a requirement; the current source inventory is not proof that every feature is built, installed, integrated or working.

This register separates what is visible in the imported repository from what still needs verification. It is deliberately conservative: do not remove a capability just because its current implementation carries an upstream name.

## Inherited capability inventory

| Capability area | Evidence in this repository | Parity expectation | Current evidence status |
|---|---|---|---|
| Application Store | `src/gleam-store-ui.c`, `system/usr/bin/gleam-store`, `system/usr/bin/gleam-sync-apps` | Browse, search, install, launch, update and remove supported apps with clear errors and trusted sources | Source files present; end-to-end behaviour not verified |
| System updates | `src/gleam-update-ui.c`, `system/usr/bin/gleam-update`, `scripts/build-gleam-update.sh` | Discover updates, explain changes, verify packages and recover safely | Source files present; signing, repository and rollback paths require audit |
| Wallpaper and appearance | `src/gleam-wallpaper-ui.c`, `src/gleam-wallpaper-daemon.c`, `system/usr/bin/gleam-wallpaper` | Browse and apply wallpapers; keep appearance changes reversible | Source files present; desktop integration not verified |
| Web applications | `src/gleam-webapps-ui.c`, `system/usr/bin/gleam-webapps`, `system/usr/bin/gleam-webapp-launch` | Create, manage, launch and remove web-app shortcuts safely | Source files present; browser/runtime requirements need verification |
| Welcome and onboarding | `src/gleam-welcome-ui.c`, `system/usr/bin/gleam-welcome` | Provide first-run guidance without forcing unsafe system changes | Source files present; first-run flow not verified |
| System tuning and diagnostics | `src/gleam-bench-ui.c`, `system/usr/bin/gleam-bench`, `system/usr/bin/gleam-boost`, `system/usr/bin/gleam-gpu`, `system/usr/bin/gleam-lite`, `system/usr/bin/gleam-bug-report` | Expose useful system information and optional tuning with transparent effects and rollback | Source files present; safety and hardware effects need audit |
| Desktop utilities | `src/cf-spotlight-ui.c`, `system/usr/bin/cf-spotlight`, `cf-spotlight-key`, `cf-focus`, `cf-doctor` | Retain search, focus and diagnostic helpers where integrated | Source files present; session wiring not verified |
| Boot and compatibility helpers | `src/gleam-boot-ui.c`, `system/usr/bin/gleam-boot`, `cf-boot-win`, `cf-compat`, `gleam-vm-tools`, `gleam-wine-sandbox` | Preserve supported boot assistance and compatibility workflows without weakening boot security | Source files present; privileged operations require review |
| Screenshot, clipboard and accessibility helpers | `system/usr/bin/gleam-shot`, `gleam-clip`, `gleam-osk` | Keep these utilities available where dependencies and desktop integration permit | Source files present; runtime behaviour not verified |
| Window effects and shell utilities | `src/gleam-glass-ui.c`, `system/usr/bin/gleam-glass`, `system/usr/bin/gleam`, `src/gleamd.c` | Preserve existing effects and supporting daemon behaviour until replacements are proven equivalent | Source files present; service lifecycle and integration need audit |

## Parity rules

1. **Preserve first.** Do not delete, disable, rename or replace an inherited feature merely to remove an upstream name.
2. **Separate branding from identifiers.** User-facing labels can become Luno after their exact UI locations are identified. Executable names, paths, package names, service units, D-Bus names, config keys and command-line interfaces remain unchanged unless a separate migration plan proves compatibility.
3. **No feature claims from filenames.** A source file or launcher is evidence of an implementation attempt, not evidence that a user-facing feature currently works.
4. **Map dependencies before edits.** Trace each UI, launcher, daemon, service, package, permission rule and configuration file as one feature.
5. **Keep security properties.** Store installation, update verification, boot configuration, partitioning, recovery and privileged tuning require explicit safety review.
6. **Test each capability independently.** Record build status, launch status, functional checks, failure handling and rollback. Then test interactions between features.
7. **Retain upstream credit and licenses.** A Luno label does not change authorship of inherited code or third-party assets.

## Verification states

- **Source present:** tracked implementation or integration file exists.
- **Build verified:** the relevant artifact compiled or packaged successfully.
- **Integration verified:** required services, permissions, dependencies and desktop entry points are connected.
- **Functional verified:** the user workflow passed its acceptance checks.
- **Hardware verified:** tested on named physical hardware and configuration.

No row should be marked complete until the evidence is recorded. Full system testing is intentionally deferred until the planned end-of-project validation pass.

## Next audit sequence

1. Trace Store UI → launcher/backend → catalogue/source configuration → package manager actions.
2. Trace Update UI → updater → signature verification → staged apply → rollback.
3. Trace wallpaper UI → daemon → desktop/session integration.
4. Trace Welcome and web-app UI → launchers → user-session integration.
5. Trace privileged helpers, boot operations and compatibility scripts with special care.

The aim is not to rebuild Gleam under a new name. The aim is to carry its useful capabilities forward as Luno, with clear provenance, safer engineering and a consistent user-facing identity.
