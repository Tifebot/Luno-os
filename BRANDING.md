# Luno OS brand identity

## Product name
**Luno OS** (spoken: “LOO-noh OS”). Use this exact spelling in public-facing copy.

## Brand idea
A calm, capable desktop operating system: approachable for everyday work, polished in presentation, and efficient on a wide range of hardware.

## Tagline
**A beautiful desktop. Built for every PC.**

## Visual identity
- **Luno Blue:** `#4F8CFF`
- **Luno Purple:** `#8B5CF6`
- **Luno Violet:** `#C084FC`
- **Luno Light:** `#E5E7EB`
- **Luno Dark:** `#0B0F1A`
- **Typography:** Inter, with a clean system sans-serif fallback.
- **Motif:** a luminous crescent moon and star, with restrained orbital and night-sky elements.
- **Tone:** clear, optimistic, capable, and never overly technical in user-facing copy.

## Naming conventions
- Operating system: **Luno OS**
- Desktop environment: **Luno Desktop** (use only for the integrated desktop experience; retain upstream component names where they are technical dependencies)
- App marketplace: **Luno Store**
- System configuration: **Luno Settings**
- First-run experience: **Luno Welcome**
- System updater: **Luno Updater**

Do not rename upstream packages, binaries, D-Bus names, services, or configuration identifiers until their compatibility and migration impact has been audited.

## Brand assets
- `assets/luno-mark.svg`: original compact L monogram/orbit mark retained for compatibility with existing references.
- `assets/luno-moon-mark.svg`: transparent crescent-and-star primary symbol.
- `assets/luno-app-icon.svg`: square application icon with the Luno night-sky palette.
- `assets/luno-wallpaper.svg`: scalable 16:9 night-sky desktop wallpaper.
- SVG files are source artwork and can be rasterized for environments that require PNG. No boot, login, installer, or system theme files are replaced by this commit.

## Attribution and licensing
Luno OS is a downstream rebrand of a source snapshot of Gleam OS. Preserve upstream copyright and license notices. This brand guide does not change the license of upstream code or third-party assets. Audit each asset and dependency before redistribution.
