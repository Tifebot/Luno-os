# Contributing to Luno OS

Thank you for helping build Luno OS.

## Before changing code

1. Read [the architecture](docs/architecture.md) and [the roadmap](docs/roadmap.md).
2. Check the upstream Cutefish implementation before replacing or duplicating a feature.
3. Keep changes focused and explain why they belong in Luno rather than upstream.
4. Preserve upstream license headers and notices.
5. Never commit credentials, signing keys, personal data or machine-specific configuration.

## Development rules

- Target Debian 13 (Trixie).
- Follow the pinned upstream toolchain and component versions.
- Prefer small, reviewable changes over broad rewrites.
- Keep privileged operations isolated and auditable.
- Do not add heavyweight dependencies without measuring their cost.
- Do not claim compatibility without testing it.
- Document local patches and the upstream revision they modify.

## Pull requests

Every pull request should include:

- The problem being solved and the intended behaviour.
- A concise list of changes.
- Build and test commands actually run.
- Results, including failures and known limitations.
- Screenshots or logs for user-visible changes where useful.
- Hardware model and relevant driver details for hardware-specific changes.

Do not mark a test as passed if it was not run. CI results and physical-hardware results must be reported separately.

## Commit messages

Use concise, imperative messages with a scope where useful:

- `docs: document desktop architecture`
- `build: pin Cutefish component revisions`
- `desktop: integrate Luno branding`
- `test: cover update verification`

## Branch and CI policy

- Work on focused branches for non-trivial changes.
- Open pull requests against `main`.
- CI must run automatically on pushes to `main` and on pull requests targeting `main`.
- Fix failing checks before merging; explain any intentionally skipped check.
- Do not use force pushes to rewrite shared history without explicit coordination.

## Security

Report security issues privately to the repository maintainers rather than publishing exploit details in an issue. Never weaken authentication, signature verification, privilege boundaries or installer safeguards to make a test pass.