#!/usr/bin/env python3
"""Colour 3: is [V3] - [1] a multiple of [V2] - [1]? Ratio per block, at q = 3/2 (exact)."""
import contextlib
import io
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "proton_weight_principles"))
sys.argv = ["principles", "2"]
with contextlib.redirect_stdout(io.StringIO()):
    from principles import characters, fmpq

q = fmpq(3, 2)
h2 = (q - 1 / q) ** 2
print("predicted for colour 2:", h2**2 / (1 - h2))
for N in (2, 3, 4):
    for J, r in characters(N, q).items():
        d = r["V2"] - r["1"]
        print(f"N={N} J={J:2d}:", "V2 = V3 = 1 on this block" if d == 0 and r["V3"] == r["1"] else (r["V3"] - r["1"]) / d)
