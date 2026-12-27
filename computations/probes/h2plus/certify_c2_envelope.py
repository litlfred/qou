#!/usr/bin/env python3
"""C2 (curve) of the certified H2+ chain (issue 14736): proved envelopes U_lo <= U <= U_hi between grid points.

Exact rational arithmetic. Input: the proved point intervals in c2-points.jsonl (certify_c2_points.py).
Fact used (dilation): h(R) = R^2 E_el(R) is concave in R, because U_s^-1 H(sR) U_s = s^-2 T + s^-1 V_R gives
s^2 E_el(sR) = min_psi (<T> + s <V_R>), a minimum of affine functions of s.
On a cell [R_k, R_k+1]:
  lower: h >= chord through the lower point values (concavity);
  upper: h <= min of the two neighbouring chords extended into the cell (concavity: a chord to the left of
         R_k has slope >= h'(R_k), one to the right of R_k+1 has slope <= h'(R_k+1)).
Each bound is a line A + B R in h, so U = (A + B R)/R^2 + 1/R. Coefficients are rounded outward to
denominator 2^60 so the cells stay short; rounding A and B down (up) lowers (raises) A + B R for R > 0.
"""
from __future__ import annotations

import json
from qou_substrate.witness import q0_stamped  # q0Anchor stamp (qou-3f7a)
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()

HERE = Path(__file__).resolve().parent
PTS = HERE / "c2-points.jsonl"
OUT = HERE / "h2plus-certified-c2.envelope.json"
WIT = HERE / "h2plus-certified-c2.witness.json"
D = 2 ** 60


def down(x):
    return F((x.numerator * D) // x.denominator, D)


def up(x):
    return F(-((-x.numerator * D) // x.denominator), D)


def sci(x):
    """Display only: a Fraction to 4 significant digits (mpmath, no float64)."""
    return mp.nstr(mp.mpf(x.numerator) / x.denominator, 4)


def load():
    rows = [json.loads(l) for l in PTS.read_text().splitlines() if l.strip()]
    pts = {}
    for r in rows:
        R = F(r["R"])
        Elo, Ehi = F(r["U_lo"]) - 1 / R, F(r["U_hi"]) - 1 / R
        assert Elo <= Ehi
        pts[R] = (R * R * Elo, R * R * Ehi)                 # interval for h(R)
    return sorted(pts.items())


def line(R0, h0, R1, h1):
    B = (h1 - h0) / (R1 - R0)
    return h0 - B * R0, B                                  # A, B with h = A + B R


def cells(pts):
    out = []
    for k in range(len(pts) - 1):
        (R0, (l0, u0)), (R1, (l1, u1)) = pts[k], pts[k + 1]
        A, B = line(R0, l0, R1, l1)
        lo = (down(A), down(B))
        ups = []
        if k >= 1:                                         # left chord, slope taken as large as possible
            Rm, (lm, um) = pts[k - 1]
            Bu = (u0 - lm) / (R0 - Rm)
            ups.append((up(u0 - Bu * R0), up(Bu)))
        if k + 2 < len(pts):                               # right chord, slope taken as small as possible
            Rp, (lp, upp) = pts[k + 2]
            Bu = (upp - l1) / (Rp - R1)
            ups.append((up(u1 - Bu * R1), up(Bu)))
        if not ups:
            continue
        out.append((R0, R1, lo, ups))
    return out


def width(c):
    """Largest gap h_hi - h_lo on the cell, divided by R^2 (an E_h gap), exact at the candidate points."""
    R0, R1, (A, B), ups = c
    cand = [R0, R1]
    if len(ups) == 2:
        (a1, b1), (a2, b2) = ups
        if b1 != b2:
            x = (a2 - a1) / (b1 - b2)
            if R0 < x < R1:
                cand.append(x)
    return max((min(a + b * x for a, b in ups) - (A + B * x)) / (x * x) for x in cand)


def main():
    pts = load()
    cs = cells(pts)
    ws = [(width(c), c[0], c[1]) for c in cs]
    bands = {}
    for lo, hi in ((F(2, 5), F(1)), (F(1), F(4)), (F(3, 2), F(7, 2)), (F(4), F(8)), (F(8), F(40))):
        sel = [w for w, a, b in ws if lo <= a and b <= hi]
        if sel:
            bands[f"{lo}-{hi}"] = {"cells": len(sel), "max_gap_Eh": sci(max(sel))}
    OUT.write_text(json.dumps([{"R0": str(R0), "R1": str(R1), "lo": [str(A), str(B)],
                                "hi": [[str(a), str(b)] for a, b in ups]} for R0, R1, (A, B), ups in cs], default=_mpf_strict_json_default) + "\n")
    wmax = max(ws)
    out = {"computation": "h2plus-certified-c2", "issue": 14736, "points": len(pts), "cells": len(cs),
           "bands": bands, "max_gap_Eh": sci(wmax[0]), "worst_cell": [str(wmax[1]), str(wmax[2])],
           "assertions": [{"name": "every_cell_nonnegative_gap", "passed": all(w >= 0 for w, _, _ in ws)}]}
    out["allPassed"] = all(a["passed"] for a in out["assertions"])
    WIT.write_text(json.dumps(q0_stamped(out, "independent",
        reason="reads no value of q0: certified Born-Oppenheimer H2+ adiabatic potential envelope in atomic units"), indent=2, default=_mpf_strict_json_default) + "\n")
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
