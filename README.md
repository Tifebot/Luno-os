# Luno OS

**A beautiful desktop. Built for every PC.**

Luno OS is a Debian 13 (Trixie)-based desktop project. Its initial codebase is a source snapshot of the Tifebot-maintained Gleam OS fork, with the Cutefish desktop stack and a collection of native utilities.

This repository is being adapted into Luno OS through a conservative visual and user-facing rebrand. The existing system implementation is being preserved; this is a development foundation, **not yet a validated Luno release**.

## Project status

- **Base:** Debian 13 (Trixie)
- **Desktop foundation:** Cutefish components and Wayland-oriented utilities
- **Language mix:** native C utilities, shell scripts, Python build and maintenance scripts, configuration and desktop assets
- **Status:** rebrand and documentation work; build, installer, update and hardware validation remain separate milestones

## Included components

The imported snapshot includes source and integration files for:

- A GTK-based application-store interface and its command-line/backend integration
- System update UI and update scripts
- Wallpaper UI and daemon
- Web-app manager and launcher
- First-run welcome UI
- Hardware tuning, compatibility helpers and desktop integration
- Build scripts, documentation, assets and system configuration

The presence of source files does not mean every component is currently built, installed, connected to a live service, or verified to work. The existing components are being retained rather than rewritten as part of the rebrand.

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

## Rebrand scope and safety

The goal is to retain the existing Gleam/Cutefish implementation and change only Luno's public-facing identity: product wording, logos, artwork, screenshots and documentation.

To protect functionality, this rebrand does **not** rename or replace internal executable names, service names, configuration paths, package identifiers, D-Bus interfaces, boot hooks, updater components, installer logic or dependencies. Existing upstream identifiers may remain in the code where changing them could break system integration. No blind global text replacement is permitted.

No generated ISO should be installed on a daily-use machine until its build, boot, installer, update and recovery paths have been tested in disposable environments.

## Original project credit and attribution

Luno OS is a downstream rebrand and is not the original creator of the system it is based on.

- **Original project:** [Gleam OS / GleamOS by Gleam Studios](https://github.com/Spidermonkey1234/gleam-os)
- **Original upstream repository and account:** [Spidermonkey1234/gleam-os](https://github.com/Spidermonkey1234/gleam-os)
- **Intermediate fork used for the Luno snapshot:** [Tifebot/gleam-os](https://github.com/Tifebot/gleam-os)
- **Imported source commit:** `e60b2149698d032547bd37c8c8ea71458a58a382`

Credit for the original Gleam OS project belongs to its original creator and upstream project, not to Luno. Tifebot is credited for the intermediate fork from which this snapshot was taken. See [LUNO_FORK_NOTES.md](LUNO_FORK_NOTES.md) and [LICENSE](LICENSE). Original copyright and license notices must remain with the code. Third-party assets and dependencies retain their own licensing terms.
