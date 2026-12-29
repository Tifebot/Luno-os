# Luno OS roadmap

This roadmap is intentionally staged. A milestone is complete only when its acceptance checks pass and the evidence is recorded.

## Stage 0 — Project foundation

- [x] Establish project identity and repository.
- [x] Record Debian 13 and Cutefish architecture decisions.
- [x] Define contribution and testing expectations.
- [ ] Confirm upstream component revisions and licenses.
- [ ] Add repository CI and verify its first automatic run.

**Exit criteria:** a clean, documented repository with CI running on pushes and pull requests.

## Stage 1 — Upstream feasibility and reproducible build

- [ ] Audit upstream repositories, licenses, activity and build instructions.
- [ ] Pin a compatible set of Cutefish component revisions.
- [ ] Build the required components on a clean Debian 13 environment.
- [ ] Produce Debian packages with recorded build inputs.
- [ ] Verify the session starts on supported graphics hardware.

**Exit criteria:** reproducible package build and a bootable desktop session on a documented test machine.

## Stage 2 — Luno-branded base system

- [ ] Define Luno identity, icons, typography, wallpapers and boot visuals.
- [ ] Build a Debian live image using the pinned package set.
- [ ] Add safe installer integration and partitioning safeguards.
- [ ] Validate boot, login, shutdown, reboot and recovery paths.

**Exit criteria:** installable Luno development image, validated without risking the tester's existing data.

## Stage 3 — Core desktop experience

- [ ] Integrate panel, dock, launcher, notifications and lock screen.
- [ ] Integrate Settings, Files and core native applications.
- [ ] Implement keyboard shortcuts, display controls and accessibility.
- [ ] Validate Wayland, Xwayland and portal application compatibility.

**Exit criteria:** coherent daily-use desktop with documented known limitations.

## Stage 4 — Luno ecosystem

- [ ] Luno Store: trusted catalog, install/remove and update flows.
- [ ] Luno Update: signed updates, staged deployment and recovery.
- [ ] Luno Care: diagnostics and transparent system maintenance.
- [ ] Luno Welcome: first-run setup and onboarding.
- [ ] Luno Wallpapers and appearance management.

**Exit criteria:** each application has automated tests, clear permissions and real end-to-end validation.

## Stage 5 — Performance and hardware qualification

- [ ] Establish idle RAM, CPU, boot and application-launch baselines.
- [ ] Test graphics drivers, Wi-Fi, Bluetooth, audio and touchpads.
- [ ] Test suspend/resume, battery behaviour and external displays.
- [ ] Test low-memory behaviour and graceful feature degradation.
- [ ] Maintain a public compatibility matrix.

**Exit criteria:** published measurements and a defined supported-hardware list.

## Stage 6 — Release engineering

- [ ] Automated package and ISO builds.
- [ ] Signed repository metadata and release artifacts.
- [ ] Checksums, provenance and release notes.
- [ ] Upgrade, rollback and recovery tests.
- [ ] Release candidate testing on real hardware.

**Exit criteria:** repeatable release process with documented rollback and support policy.

## Status vocabulary

- **Planned:** not implemented.
- **In progress:** implementation exists but acceptance checks are incomplete.
- **Built:** artifact was produced successfully.
- **CI verified:** automated checks passed in the named workflow.
- **Hardware verified:** tested on the named physical hardware and configuration.
- **Released:** published artifact with checksums and release notes.

Never use “working”, “supported” or “complete” without naming the evidence.