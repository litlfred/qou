#!/usr/bin/env python3
"""Fail if a computations/ call to mirror_displacement_mev omits cell=.

The default cell flipped from c = 1 to c = q0^2 (owner 2026-12-04); a call that does not
name its cell silently changes meaning with the default (bean qou-cdrf). Exit 1 on any hit."""
import re, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parent.parent
PAT = re.compile(r"\bmirror_displacement_mev\(")
bad = []
for p in (ROOT / "computations").rglob("*.py"):
    if p.name == "coulomb_energy.py" or "__pycache__" in p.parts:
        continue
    src = p.read_text(errors="replace")
    for m in PAT.finditer(src):
        i, depth, j = m.end(), 1, m.end()
        while j < len(src) and depth:
            depth += {"(": 1, ")": -1}.get(src[j], 0)
            j += 1
        if "cell=" not in src[i:j] and not src[max(0, m.start() - 4):m.start()].endswith("def "):
            bad.append(f"{p.relative_to(ROOT)}:{src.count(chr(10), 0, m.start()) + 1}")
for b in bad:
    print("missing cell=:", b)
print(f"{len(bad)} call(s) without an explicit cell=")
sys.exit(1 if bad else 0)
