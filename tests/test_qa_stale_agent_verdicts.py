"""The stale-verdict triage reads the attestation store, and says so when it reads nothing."""
from __future__ import annotations

import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCRIPT = ROOT / "scripts/qa-stale-agent-verdicts.py"


def run(*args: str) -> subprocess.CompletedProcess:
    return subprocess.run([sys.executable, str(SCRIPT), *args], capture_output=True, text=True)


def test_reads_blocks():
    r = run()
    assert r.returncode == 0, r.stderr
    n = int(next(l for l in r.stdout.splitlines() if l.startswith("blocks with a QA record")).split(":")[1])
    assert n > 1000


def test_an_empty_scan_is_an_error():
    r = run("--root", "no-such-tree")
    assert r.returncode == 2
    assert "nothing was checked" in r.stderr
