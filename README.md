# Luno OS

**A complete, lightweight Linux desktop operating system.**

Luno OS is a Debian 13 (Trixie)-based operating system project built around the Cutefish desktop architecture: a native Wayland compositor and shell, a shared C++20/Skia UI toolkit, and integrated system services and applications.

The goal is a cohesive, maintainable desktop that feels polished without sacrificing responsiveness on modest hardware.

> **Project status:** Foundation stage. This repository currently documents the architecture and development process; it is not yet a bootable distribution or a tested installer.

## Project goals

- Deliver a complete desktop experience with a consistent native interface.
- Keep memory, CPU, storage, and startup costs measurable and controlled.
- Support modern Wayland applications and legacy X11 applications through Xwayland.
- Provide a dependable installer, update mechanism, recovery path, and application ecosystem.
- Build reproducibly with automated checks and transparent release provenance.
- Test on real hardware as well as in CI; never label an untested feature as working.

## Technology direction

| Area | Direction |
| --- | --- |
| Base | Debian 13 Trixie |
| Session | Wayland |
| Desktop | Cutefish compositor and shell architecture |
| UI toolkit | Cutefish Toolkit, C++20 and Skia |
| System integration | systemd, D-Bus, polkit, NetworkManager, BlueZ, UPower, PipeWire |
| Application compatibility | Wayland, Xwayland, XDG Desktop Portals |
| Build | CMake, Ninja, Clang; GN/Ninja for Skia as required upstream |
| Tests | GoogleTest and headless compositor/toolkit tests |
| Packaging | Debian packages and live-build ISO pipeline |

The upstream component set and build order are documented in [Architecture](docs/architecture.md). Luno-specific applications and services will be added in stages rather than replacing working upstream foundations prematurely.

## Planned product areas

- **Luno Desktop:** session, dock, launcher, panel, notifications, lock screen and display controls.
- **Luno Settings:** system, appearance, devices, network, accounts and accessibility.
- **Luno Files:** file management and desktop integration.
- **Luno Store:** discover, install and update applications.
- **Luno Update:** signed system and component updates with recovery safeguards.
- **Luno Care:** diagnostics, storage and startup management.
- **Luno Welcome:** first-run setup and guided onboarding.
- **Installer and recovery:** safe installation, partitioning, boot setup and recovery workflow.

These are roadmap items, not claims that the features already exist.

## Repository layout

```text
.
├── .github/
│   └── workflows/
│       └── ci.yml
├── docs/
│   ├── architecture.md
│   └── roadmap.md
├── packaging/
├── branding/
├── apps/
├── services/
├── tests/
├── CONTRIBUTING.md
└── README.md
```

Directories for implementation will be introduced with their first real code; this initial layout is a guide, not a collection of empty placeholder projects.

## Development

Read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting changes. CI runs automatically on pushes to `main` and on pull requests targeting `main`.

## Upstream

Luno builds on the open-source [Cutefish project](https://cutefish.org/) and its [GitHub repositories](https://github.com/cutefishos). We will preserve upstream license notices, document local patches, and track the exact upstream revisions used by each build.

## License

Luno-specific source code will receive an explicit license before implementation begins. Upstream Cutefish components retain their own licenses; see each upstream repository and its license files.