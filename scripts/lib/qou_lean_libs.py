"""The `qou` Lake package's own libraries, read from its lakefile.

One source for every script that needs the list of local library roots
(`QOU`, `MathlibExt`, the theme packages, ...). Until 2026-12-28 seven
scripts each kept their own hand-written tuple, so a new library had to be
added in seven places and a missed one silently dropped its modules from
that script's scope. Libraries whose `srcDir` is not "." (the content-block
shadow tree) are left out: their modules are not under the Lean root.

Run as a script, it prints the names one per line (for shell callers).
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LAKEFILE = ROOT / "folio" / "quantum-observable-universe" / "lean" / "lakefile.toml"

# Order used when the lakefile cannot be read (a sparse checkout, a test).
FALLBACK = ("QOU", "MathlibExt", "QCalculus", "TwistedFrobeniusHopf",
            "ToricConicOpt", "CompactQuantumMetrics", "HeckeTemperleyLieb",
            "BraidKnotOctonion")


def local_libs(lakefile: Path = LAKEFILE) -> tuple[str, ...]:
    """Names of the `[[lean_lib]]` stanzas with `srcDir = "."`, QOU first."""
    try:
        text = lakefile.read_text(encoding="utf-8")
    except OSError:
        return FALLBACK
    names: list[str] = []
    for block in re.split(r"^\[\[lean_lib\]\]\s*$", text, flags=re.M)[1:]:
        block = re.split(r"^\[", block, maxsplit=1, flags=re.M)[0]
        name = re.search(r'^name\s*=\s*"([^"]+)"', block, re.M)
        src = re.search(r'^srcDir\s*=\s*"([^"]+)"', block, re.M)
        if name and (src is None or src.group(1) == "."):
            names.append(name.group(1))
    if not names:
        return FALLBACK
    names.sort(key=lambda n: n != "QOU")
    return tuple(names)


LOCAL_LIBS = local_libs()

if __name__ == "__main__":
    sys.stdout.write("\n".join(LOCAL_LIBS) + "\n")
