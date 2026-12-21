"""Shared test setup for pyhecke (bean qou-mt4n, item 3).

The Rust/Python contract tests in test_native.py, test_rust_gram.py and
test_hecke_cli.py skip when the Rust binaries or the pyhecke_native wheel are
not built. That skip is structural: in a fresh container it hides the whole
contract surface, and nothing in the default pytest output says so. This file
does two things about that:

1. It puts computations/substrate on sys.path, so the native tests that
   cross-check against hecke_core can import it without a hand-set PYTHONPATH.
2. It prints a STRUCTURAL SKIP section at the end of every run that skipped
   any of those tests, naming the count and the build commands. Set
   PYHECKE_REQUIRE_NATIVE=1 to make such a run stop with an error instead.
"""

from __future__ import annotations

import os
import sys
from pathlib import Path

import pytest

_REPO_ROOT = Path(__file__).resolve().parents[3]
_SUBSTRATE = _REPO_ROOT / "computations" / "substrate"
if _SUBSTRATE.is_dir() and str(_SUBSTRATE) not in sys.path:
    sys.path.append(str(_SUBSTRATE))

# Skip reasons written by the three contract modules.
_STRUCTURAL_MARKERS = ("pyhecke_native", "binary not built")
_BUILD_HINT = (
    "build them with: bash scripts/build-pyhecke-native.sh  and  "
    "cargo build --release (in crates/hecke-engine)"
)


def _is_structural(reason: str) -> bool:
    return any(m in reason for m in _STRUCTURAL_MARKERS)


def pytest_collection_modifyitems(config, items):
    if os.environ.get("PYHECKE_REQUIRE_NATIVE") != "1":
        return
    blocked = []
    for item in items:
        for mark in item.iter_markers(name="skipif"):
            if mark.args and mark.args[0] and _is_structural(mark.kwargs.get("reason", "")):
                blocked.append(item.nodeid)
                break
    if blocked:
        raise pytest.UsageError(
            f"PYHECKE_REQUIRE_NATIVE=1 but {len(blocked)} Rust/Python contract "
            f"test(s) would skip (first: {blocked[0]}). {_BUILD_HINT}."
        )


def pytest_terminal_summary(terminalreporter):
    skipped = terminalreporter.stats.get("skipped", [])
    n = 0
    for rep in skipped:
        longrepr = rep.longrepr
        reason = longrepr[2] if isinstance(longrepr, tuple) and len(longrepr) == 3 else str(longrepr)
        if _is_structural(reason):
            n += 1
    if n:
        terminalreporter.section("STRUCTURAL SKIP (bean qou-mt4n)", sep="=", yellow=True)
        terminalreporter.write_line(
            f"{n} Rust/Python contract test(s) did NOT run, because the Rust "
            f"binaries or the pyhecke_native wheel are not built here."
        )
        terminalreporter.write_line(f"A green run here says nothing about that contract; {_BUILD_HINT}.")
