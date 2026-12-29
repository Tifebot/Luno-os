# Luno Desktop visual theme — design specification

**Status:** Design reference only. Not installed, enabled, or wired into the desktop.

[Open the standalone desktop concept preview](luno-desktop-preview.html).

This specification defines the intended Luno visual language while preserving the existing Gleam/Cutefish desktop implementation. It is not a GTK theme, Qt theme, shell extension, or configuration overlay.

## Design principles
1. Keep the current desktop layout, workflows, keyboard shortcuts, and application behaviour.
2. Prefer restrained translucency, soft depth, generous spacing, and clear hierarchy.
3. Keep controls readable and usable on ordinary laptop displays.
4. Respect the user's existing light/dark preference; do not force a mode.
5. Avoid Apple logos, Apple product names, or copied proprietary artwork.

## Colour tokens

| Token | Hex | Intended use |
|---|---|---|
| Luno Blue | `#4F8CFF` | Primary actions and focus |
| Luno Purple | `#8B5CF6` | Secondary accent |
| Luno Violet | `#C084FC` | Decorative highlight |
| Night | `#0B0F1A` | Dark canvas |
| Deep Navy | `#101A36` | Dark elevated surfaces |
| Cloud | `#F5F7FC` | Light canvas |
| Mist | `#E7ECF5` | Light elevated surfaces |
| Ink | `#182033` | Light-mode text |
| Snow | `#F7F9FF` | Dark-mode primary text |

## Typography
- Preferred family: Inter.
- Fallback: system sans-serif.
- Use regular weights for body copy and medium/semibold for labels and headings.
- Do not bundle or install fonts as part of this design-only stage.

## Surface and component direction
- Panels: subtle translucent or solid surfaces with clear contrast.
- Corners: consistent, moderately rounded geometry; avoid excessive pill-shaped controls.
- Shadows: soft and low-opacity; never rely on shadow alone to communicate boundaries.
- Icons: consistent stroke weight and simple silhouettes.
- Motion: short, subtle transitions; provide no motion where the existing toolkit cannot support them accessibly.

## Wallpaper variants
- Dark: `assets/luno-wallpaper.svg`
- Light: `assets/luno-wallpaper-light.svg`

Both are original Luno concept artwork. SVG source files are scalable and can be rendered to PNG for environments that require raster wallpapers.

## Rollout safety
This document and the wallpaper assets are not applied to any system configuration. Do not replace existing theme directories, desktop settings, display-manager assets, boot artwork, or wallpaper defaults based only on this specification.

Before any future activation:
1. Identify the exact theme mechanism used by the target desktop session.
2. Confirm all referenced assets and dependencies exist.
3. Prepare a reversible user-level preview first.
4. Capture the current settings and provide a one-command rollback.
5. Test in a separate user session or disposable image before considering system-wide defaults.
