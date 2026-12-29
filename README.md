# Luno OS

**A beautiful desktop. Built for every PC.**

Luno OS is a Debian 13 (Trixie)-based desktop project. Its initial codebase is a source snapshot of the Tifebot-maintained Gleam OS fork, with the Cutefish desktop stack and a collection of native utilities.

This repository is now being adapted into Luno OS. The imported code is a development foundation, **not yet a validated Luno release**.

## Project status

- **Base:** Debian 13 (Trixie)
- **Desktop foundation:** Cutefish components and Wayland-oriented utilities
- **Language mix:** native C utilities, shell scripts, Python build and maintenance scripts, configuration and desktop assets
- **Status:** active port and rebrand; build, installer, update and hardware validation remain separate milestones

## Included components

The imported snapshot includes source and integration files for:

- A GTK-based application-store interface and its command-line/backend integration
- System update UI and update scripts
- Wallpaper UI and daemon
- Web-app manager and launcher
- First-run welcome UI
- Hardware tuning, compatibility helpers and desktop integration
- Build scripts, documentation, assets and system configuration

The presence of source files does not mean every component is currently built, installed, connected to a live service, or verified to work. The Store's catalogue and package-source behaviour in particular must be audited before we describe it as a production-ready Luno app marketplace.

## Repository map

| Path | Purpose |
|---|---|
| `src/` | Native C/GTK utilities, including the Store UI |
| `system/` | Files intended for integration into the target filesystem |
| `scripts/` | Build, release and compatibility scripts |
| `docs/` | Architecture, roadmap and project documentation |
| `assets/` | Project and desktop artwork |
| `BRANDING.md` | Luno identity and naming rules |
| `LUNO_FORK_NOTES.md` | Source snapshot and licensing provenance |

## Development

The native utility Makefile is in `src/Makefile`. It expects a Debian-like build environment with GCC, make, pkg-config, GTK 3 and GIO development headers. From the repository root:

```sh
make -C src
```

This command is a build entry point, not a claim that the current source compiles successfully on every environment. The CI workflow currently runs repository-document checks and Python bytecode compilation; it does not yet perform a complete OS or ISO build.

## Safety and migration policy

We are preserving the imported functionality while changing the product identity. Technical identifiers—binary names, service names, configuration directories, package names, D-Bus interfaces, boot hooks and updater paths—must not be renamed by blind text replacement. Each migration must update all callers and include checks for both the new and old paths where compatibility requires it.

No generated ISO should be installed on a daily-use machine until its build, boot, installer, update and recovery paths have been tested in disposable environments.

## Licensing and attribution

Luno OS began as a snapshot of [Tifebot/gleam-os](https://github.com/Tifebot/gleam-os), derived from [Spidermonkey1234/gleam-os](https://github.com/Spidermonkey1234/gleam-os). See [LUNO_FORK_NOTES.md](LUNO_FORK_NOTES.md) and [LICENSE](LICENSE). Preserve upstream copyright notices and review third-party assets and dependencies under their own licenses.
