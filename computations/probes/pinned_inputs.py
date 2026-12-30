"""Read a preregistered probe's inputs as they were at the commit of its registered run.

A preregistered probe is a test against a fixed baseline. When it reads live tables
(the production mass table, the Coulomb module), a later change to those tables turns
a re-run into a different experiment. Owner ruling 2026-12-27 (docs/coordination/
owner-rulings.md): such probes are pinned to the inputs of their registered run.
The probe's own code stays live; only its inputs are read from git.
"""
from __future__ import annotations

import importlib.util
import subprocess
import sys
import tempfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]


def text_at(sha: str, relpath: str) -> str:
    """File content at commit `sha` (fetch the commit first in a shallow clone)."""
    return subprocess.run(["git", "show", f"{sha}:{relpath}"], cwd=REPO,
                          capture_output=True, text=True, check=True).stdout


def module_at(sha: str, relpath: str, name: str, data: tuple = ()):
    """Import the module at `relpath` as it was at `sha`, under the name `name`.

    The module is written into a temporary tree that mirrors the repository layout, so
    a file it reads relative to its own location resolves inside that tree; list those
    files (repository paths) in `data` and they are extracted there at the same commit.
    Its own imports resolve against the live tree."""
    root = Path(tempfile.mkdtemp(prefix="pinned-"))
    for p in data:
        dst = root / p
        dst.parent.mkdir(parents=True, exist_ok=True)
        dst.write_text(text_at(sha, p), encoding="utf-8")
    f = root / Path(relpath).parent / (name + ".py")
    f.parent.mkdir(parents=True, exist_ok=True)
    f.write_text(text_at(sha, relpath), encoding="utf-8")
    spec = importlib.util.spec_from_file_location(name, f)
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod


# Non-producer git-show helper declaration (bean qou-po7i): `writes_witness` matches
# `dst.write_text(...)` + `COULOMB_DATA` below, although this module only extracts
# pinned historical git blobs into a temp directory and never reads q0 or writes a witness.
Q0_ANCHOR_DECLARATION = {
    "q0Anchor": "independent",
    "q0AnchorReason": "git-show input-pinning helper extracting historical blobs into a temp tree; writes no witness and reads no live q0",
}

# Files coulomb_energy reads next to itself.
COULOMB_DATA = ("computations/probes/coulomb-shape-factor-qbessel-probe.witness.json",
                "computations/probes/coulomb-pshell-shape.witness.json")
