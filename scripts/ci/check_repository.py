#!/usr/bin/env python3
"""Small standard-library-only checks for the Luno OS repository foundation."""

from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[2]
REQUIRED_FILES = (
    "README.md",
    "CONTRIBUTING.md",
    "docs/architecture.md",
    "docs/roadmap.md",
)

def main() -> int:
    failures = []
    for relative in REQUIRED_FILES:
        path = ROOT / relative
        if not path.is_file():
            failures.append(f"Missing required project document: {relative}")
            continue
        if not path.read_text(encoding="utf-8").strip():
            failures.append(f"Project document is empty: {relative}")

    readme = ROOT / "README.md"
    if readme.is_file():
        content = readme.read_text(encoding="utf-8")
        for expected in ("Debian 13", "Wayland", "Cutefish", "Project status"):
            if expected not in content:
                failures.append(f"README.md is missing required project marker: {expected}")

    if failures:
        for failure in failures:
            print(f"FAIL: {failure}")
        return 1

    print("PASS: required Luno OS foundation documents are present and non-empty.")
    print("PASS: README contains the agreed platform and project-status markers.")
    return 0

if __name__ == "__main__":
    sys.exit(main())
