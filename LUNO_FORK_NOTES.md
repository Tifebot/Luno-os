# Luno OS fork provenance

Luno OS is beginning as a downstream source snapshot of the Tifebot-maintained Gleam OS fork.

## Source

- Repository copied: https://github.com/Tifebot/gleam-os
- Upstream project: https://github.com/Spidermonkey1234/gleam-os
- Source branch: `main`
- Source commit: `e60b2149698d032547bd37c8c8ea71458a58a382`
- Source snapshot date: 2026-12-28
- Original license: MIT (see the copied `LICENSE` file)

The copied source files and assets retain their original contents, paths, file modes and license notices in this import. The original repository's commit history is not transplanted by this snapshot import; this Luno commit records the exact source commit used.

## Downstream policy

Luno may modify, rename, replace or remove components as development proceeds. Keep the MIT copyright and license notice with redistributed copies or substantial portions of the original code. Also review each bundled asset and third-party dependency separately; the repository-level MIT license does not automatically relicense third-party assets.

## Initial state

This commit is a source import, not a validated Luno release. Gleam branding and names are intentionally retained temporarily so that the import remains traceable. The next stage is a controlled rebrand and a technical audit of build scripts, system integration, update trust, compatibility tooling and installer/release paths.

Do not run imported system scripts or install the resulting system on a daily-use machine before reviewing their effects and testing in a disposable environment.
