# Luno OS architecture

## 1. Principles

Luno follows the current Cutefish desktop architecture rather than treating the desktop as a theme layered over GNOME or KDE.

- **One Wayland compositor:** the compositor owns window management, rendering, input, shell surfaces, desktop effects, lock screen and the integrated shell.
- **One native UI toolkit:** first-party desktop applications use Cutefish Toolkit, a C++20 retained-view toolkit rendered with Skia.
- **Standard Linux services:** systemd/logind, D-Bus, polkit, NetworkManager, BlueZ, UPower, PipeWire and other system services provide the operating-system interfaces.
- **Standard application compatibility:** native Wayland clients are preferred; Xwayland supports X11 applications; XDG Desktop Portals integrate sandboxed applications.
- **Small, testable components:** each upstream component is built and tested independently, then assembled through Debian packaging.

There is no GNOME Shell, KDE Plasma, KWin or KDE Frameworks dependency in the core Cutefish desktop architecture.

## 2. Platform

- Distribution base: Debian 13 (Trixie).
- Initial target architecture: amd64. arm64 remains a planned target and must pass its own build and hardware validation before release.
- Display protocol: Wayland.
- Legacy application compatibility: Xwayland.
- Init and service manager: systemd.
- Audio and screen-capture infrastructure: PipeWire.
- Inter-process communication: D-Bus.
- Privileged operations: polkit and narrowly scoped system services.

## 3. Upstream component map

The following names reflect the current upstream Cutefish project. Luno will pin tested revisions and package them through its own reproducible build pipeline.

| Component | Responsibility |
| --- | --- |
| cutefish-toolkit | Shared C++20 UI toolkit; Skia rendering |
| cutefish-framework | Clients for system services, file operations and PDF support |
| cutefish-compositor | Wayland compositor, window manager, renderer, desktop shell, lock screen and Xwayland integration |
| cutefish-core | Session, application runtime, system services, polkit agent, privacy service and screen recorder |
| cutefish-dm | Display and login manager |
| filemanager | File manager and shared file-manager daemon, including desktop icons and file dialogs |
| xdg-desktop-portal-cutefish | Portal backend for file chooser, settings, idle inhibition and screen casting |
| qt-plugins | Qt 6 platform integration and image formats |
| cutefish-computer-use | Optional consent-based MCP interface for desktop automation |
| cutefish-webkit | Optional WebKit engine integrated with Skia |
| Applications | Native settings, terminal, editor, preview, media, calendar, calculator, clock, disk utility and system monitor |
| packaging | Debian packaging, package repository and live ISO configuration |

Optional components will not be included in the base installation unless their value, maintenance cost and resource impact are justified.

## 4. Build system

- CMake is used by the desktop repositories.
- Ninja is the preferred build executor.
- Clang is part of the upstream toolchain; the toolkit builds its pinned Skia dependency with GN and Ninja.
- Rust/Cargo is used by optional components where upstream requires it.
- Dependencies must come from Debian 13 or be pinned to an auditable upstream revision.
- Builds must record source revisions, dependency versions and build inputs.

The authoritative build instructions and dependency list are maintained upstream in the [Cutefish build guide](https://cutefish.org/docs/building/). Do not copy a stale dependency list into scripts without checking it against the pinned source revisions.

## 5. Boot and session flow

The intended upstream flow is:

1. Firmware starts the bootloader and Linux kernel.
2. systemd starts the system services and Cutefish display manager.
3. The display manager presents the login screen through the compositor.
4. After authentication, the session starts the compositor and required desktop services.
5. The compositor presents the shell and manages Wayland clients.
6. Xwayland starts on demand when a legacy X11 application requires it.

Luno-specific boot branding and first-run setup must not weaken boot integrity, authentication or recovery.

## 6. Packaging and image production

Luno will maintain a separate packaging layer that:

- Builds Debian packages in dependency order.
- Pins upstream component revisions.
- Applies Luno branding and documented patches.
- Produces signed APT metadata and release artifacts.
- Builds a live ISO from the same package set.
- Publishes checksums, build logs and source provenance.

The upstream Cutefish packaging repository is a technical reference, not an automatic source of trusted Luno release artifacts. Luno must independently validate what it imports.

## 7. Performance and compatibility

Performance is a release requirement, not a marketing claim.

Every milestone should measure:
- Idle RAM after login.
- CPU usage at idle and during common desktop actions.
- Boot-to-login and login-to-ready time.
- Application launch time.
- Battery impact and suspend/resume reliability.
- GPU and display compatibility, including fractional scaling where supported.

The compositor requires working kernel modesetting and a suitable EGL/OpenGL ES 2 driver. Hardware without a supported graphics path must be identified early; do not promise universal compatibility.

## 8. Security boundaries

- No application receives root privileges merely to simplify integration.
- Privileged work belongs in small, auditable services protected by polkit and D-Bus policy.
- Updates must verify signed repository metadata and package integrity.
- Release artifacts must include checksums and traceable build provenance.
- Computer-use/automation access is optional, explicit and consent-based.
- Installer operations that erase or repartition disks require clear confirmation and must never run implicitly.

## 9. Testing strategy

- CI: repository structure, documentation and static checks on every push and pull request.
- Component tests: upstream GoogleTest suites.
- UI tests: headless Skia rendering, layout dumps and scripted input where supported.
- Compositor tests: headless compositor and fake system services.
- Image tests: ISO build, boot validation and installer tests.
- Hardware tests: real-laptop checks for Wi-Fi, Bluetooth, graphics, audio, suspend/resume, battery and storage.

A passing documentation CI job is not evidence that the desktop, ISO or hardware works. Each result must state exactly what was tested.