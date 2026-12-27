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


def module_at(sha: str, relpath: str, name: str):
    """Import the module at `relpath` as it was at `sha`, under the name `name`.
    Its own imports resolve against the live tree."""
    d = Path(tempfile.mkdtemp(prefix="pinned-"))
    f = d / (name + ".py")
    f.write_text(text_at(sha, relpath), encoding="utf-8")
    spec = importlib.util.spec_from_file_location(name, f)
    mod = importlib.util.module_from_spec(spec)
    sys.modules[name] = mod
    spec.loader.exec_module(mod)
    return mod
