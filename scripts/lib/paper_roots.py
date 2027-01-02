"""The folders that hold the MEQOU paper's .lean and block files.

The paper was one folder, folio/quantum-observable-universe. Since the
five-paper split (PR 21664) its chapters live in folio/meqou-*, and only the
Lean package (lean/) stays in the old folder. A ratchet that scans the old
folder alone silently stops seeing every content-block .lean sibling, and a
ratchet reports only NEW hits, so that loss reads as clean.

Chapter folder names are unique across the five papers, so a key written
relative to a paper folder ("<chapter>/<stem>.lean", "lean/QOU/...") names one
file whichever paper holds it, and existing baselines keep their keys.
"""
from pathlib import Path

OLD = "folio/quantum-observable-universe"


def paper_roots(root: Path) -> list[Path]:
    return [root / OLD] + sorted(p for p in (root / "folio").glob("meqou-*") if p.is_dir())


def paper_files(root: Path, pattern: str = "*.lean"):
    """Yield (path, key) for every file under a paper folder, key relative to it."""
    for base in paper_roots(root):
        for p in sorted(base.rglob(pattern)):
            yield p, p.relative_to(base).as_posix()


def paper_folder_of(root: Path, key: str) -> str | None:
    """The repo-relative path for a paper-relative key, or None."""
    for base in paper_roots(root):
        if (base / key).exists():
            return (base / key).relative_to(root).as_posix()
    return None
