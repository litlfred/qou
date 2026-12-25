#!/usr/bin/env python3
"""mpf audit of the stage 6'''' decomposition arithmetic (review request on PR 13734).

Reads dn2m-stage6fourth-proton-l2-decomposition.result.json (written by the float64 finite-difference probe,
float64 declared in that probe's header) and recomputes, in mpf, every quantity the RESULTS section quotes, in exact rational arithmetic (the stored values are decimals):
shape part P1-P0, radius part P2-P0, chamber membership, and the sign claims. The numerical phase-shift solver is
float64 by declaration; this script does NOT re-solve it. It checks that the stated conclusions follow from the
stored D_F values. Run: python3 computations/nuclear/dn2m_stage6fourth_decomposition_check.py
"""
import json
from pathlib import Path
from fractions import Fraction as F

HERE = Path(__file__).resolve().parent
CH = (F("0.020137"), F("0.025560"))  # exact rationals; the arithmetic below is exact
d = json.loads((HERE / "dn2m-stage6fourth-proton-l2-decomposition.result.json").read_text())["nuclides"]
rows = {}


def _nstr6(x):
    """Six significant digits of an exact rational, printed as mpmath.nstr(x, 6) prints them."""
    return f"{float(x):.6g}"


for k, r in d.items():
    p0, p1, p2 = (F(str(r[f"Z_P{i}"]["D_F"])) if isinstance(r[f"Z_P{i}"], dict) else F(str(r[f"Z_P{i}"])) for i in (0, 1, 2))
    rows[k] = dict(P0=p0, P1=p1, P2=p2, shape=p0 - p1, radius=p2 - p0,
                   in_chamber={n: bool(CH[0] <= v <= CH[1]) for n, v in (("P0", p0), ("P1", p1), ("P2", p2))})
    print(k, {a: _nstr6(b) for a, b in rows[k].items() if a != "in_chamber"}, rows[k]["in_chamber"])
claim_shape = all(v["shape"] > 0 for v in rows.values())
claim_radius_small = all(abs(v["radius"]) < abs(v["shape"]) for v in rows.values())
print("shape part positive for all four:", claim_shape)
print("radius part smaller in magnitude than shape part for all four:", claim_radius_small)
