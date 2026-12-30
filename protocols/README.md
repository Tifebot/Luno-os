# Cutefish Wayland protocol definitions

These XML files are upstream protocol definitions used to generate client-side
Wayland bindings for Luno's inherited Cutefish integration.

They are reproduced from:

- Repository: https://github.com/cutefishos/cutefish-compositor
- Commit: `1140e1204f21f9ba75d1221a5c87db1da2d8cf66`
- Commit date: 2026-12-25
- Paths: `protocols/cutefish-shell-v1.xml`,
  `protocols/cutefish-surface-blur-v1.xml`, and
  `protocols/cutefish-window-hints-v1.xml`

The selected upstream commit predates the Gleam source snapshot imported by
Luno (`e60b2149698d032547bd37c8c8ea71458a58a382`, 2026-12-28). The protocol
interface names, version 1 declarations, requests, and enum symbols are checked
against the calls made by Luno's inherited `cf-spotlight-ui.c` and
`gleam-wallpaper-daemon.c`.

These files are upstream interface definitions, not a replacement compositor
or a claim that the compositor implementation has been built or tested here.
The matching compositor source revision still needs to be pinned and validated
as part of the complete ISO build.

Copyright 2026 Reion Wong. All rights reserved under the BSD 3-Clause License.
See `LICENSE.cutefish-protocols` in this directory.
