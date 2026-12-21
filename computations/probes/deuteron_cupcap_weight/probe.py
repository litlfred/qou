#!/usr/bin/env python3
"""Deuteron on the ruled cup-cap bond: weight test (prereg in PREREGISTRATION.md). No fitting.
Exact: every quantity is a sympy expression over Q (decimal inputs as sp.Rational) with ln[2]
kept symbolic; it is evaluated (sp.N, 80 digits) only to print."""
import json
from pathlib import Path
import sympy as sp
from mpmath import mp
from mpmath.libmp import to_str
from qou_substrate.witness import _mpf_strict_json_default  # mpf-safe json default (qou-rlqb)

REPO = Path(__file__).resolve().parents[3]
S = json.loads((REPO / "computations/gg-hadron-datum-table.witness.json").read_text())["data"]["q0_summary"]
R = sp.Rational
q = R(S["q0"]); me = R("0.51099895069")
AME = R("2.224566229")
d = q + 1 / q; d3 = q * q + 1 + q ** -2
f = q ** 2 * (q ** 2 - 1) / (q ** 4 + 1)
units = {"E0_tower": R(S["e0_tower_mev"]), "E0_order0": R(S["e0_order_zero_mev"]), "U1_me_over_f": me / f}
weights = {"W1_one": R(1), "W2_half": R(1, 2), "W3_y2=[3]/[2]^2": d3 / d ** 2, "W4_y11=1/[2]^2": 1 / d ** 2}
L = sp.log(d)


def nstr(x, k):
    """Print-only cut: evaluate the exact expression to 80 digits, then round to k."""
    return mp.nstr(mp.mpf(str(sp.N(x, 80))), k)


def full(x):
    """Print-only cut at 80 significant digits (the witness's out_dps), formatted as mpmath does."""
    return to_str(sp.N(x, 90)._mpf_, 80)


out = {"q0": full(q), "ln[2]": full(L), "AME_MeV": full(AME), "cells": [], "P4": {}, "P3": {}}
for un, U in units.items():
    for wn, w in weights.items():
        B = w * U * L
        out["cells"].append({"unit": un, "weight": wn, "B_MeV": nstr(B, 12), "err_pct": nstr((B - AME) / AME * 100, 6)})
out["P3"] = {"model_B3_over_B2": 2, "model_B4_over_B2": 3, "AME_B3_over_B2": nstr(R("8.481796284") / AME, 6), "AME_B4_over_B2": nstr(R("28.295662378") / AME, 6)}
out["P4"] = {"production_2H_share_half_MeV": "1.139", "production_2H_share_one_MeV": "2.278", "err_share_one_pct": nstr((R("2.27828") - AME) / AME * 100, 5)}
out["weights"] = {k: nstr(v, 12) for k, v in weights.items()}
Path(__file__).with_suffix(".out.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default))
for c in out["cells"]: print(f"{c['unit']:13s} {c['weight']:18s} B={c['B_MeV']:>14s}  err={c['err_pct']}%")
print(out["P3"]); print(out["P4"]); print(out["weights"])
