# Luno ISO build configuration

The first installer image targets Debian 13 (Trixie), amd64.

## Desktop source and compatibility lock

The desktop packages are supplied by the official Cutefish Debian 13 APT archive.
Exact package versions are pinned in
`config/package-lists/cutefish-pinned.list.chroot` and were recovered from the
published package manifest for `cutefish-1.0-nightly-20261227-2226-amd64`:

https://download.cutefish.org/iso/nightly/cutefish-1.0-nightly-20261227-2226-amd64.packages

That manifest records compositor source revision `1140e12` and toolkit
revision `6c8e76b`. These match the upstream Cutefish protocol definitions
recovered into Luno's `protocols/` directory. The APT archive signing key, source list, live hooks and base package lists are
reproduced from `cutefishos/packaging` commit
`4cbd29415a72fbdfaabe0d8644bee122be845544` (2026-12-27).

Cutefish component names remain internal dependencies; Luno's release identity
is applied after package installation.

## Installer

The live image includes the upstream `cutefish-installer` package from the
same pinned desktop generation. Its install path is retained rather than
replaced with an untested installer.

## Build boundary

This configuration is not itself an ISO. The build workflow must complete,
upload an artifact and pass boot/installer acceptance before the image is
considered ready for hardware testing.
