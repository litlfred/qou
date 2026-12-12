#!/usr/bin/env python3
"""Deuteron on the ruled cup-cap bond: weight test (prereg in PREREGISTRATION.md). mpmath 80 dps, no fitting."""
import json
from pathlib import Path
from mpmath import mp, mpf, log

mp.dps = 80
REPO = Path(__file__).resolve().parents[3]
S = json.loads((REPO / "computations/gg-hadron-datum-table.witness.json").read_text())["data"]["q0_summary"]
q = mpf(S["q0"]); me = mpf("0.51099895069")
AME = mpf("2.224566229")
d = q + 1 / q; d3 = q * q + 1 + q ** -2
f = q ** 2 * (q ** 2 - 1) / (q ** 4 + 1)
units = {"E0_tower": mpf(S["e0_tower_mev"]), "E0_order0": mpf(S["e0_order_zero_mev"]), "U1_me_over_f": me / f}
weights = {"W1_one": mpf(1), "W2_half": mpf(1) / 2, "W3_y2=[3]/[2]^2": d3 / d ** 2, "W4_y11=1/[2]^2": 1 / d ** 2}
L = log(d)
out = {"q0": str(q), "ln[2]": str(L), "AME_MeV": str(AME), "cells": [], "P4": {}, "P3": {}}
for un, U in units.items():
    for wn, w in weights.items():
        B = w * U * L
        out["cells"].append({"unit": un, "weight": wn, "B_MeV": mp.nstr(B, 12), "err_pct": mp.nstr((B - AME) / AME * 100, 6)})
out["P3"] = {"model_B3_over_B2": 2, "model_B4_over_B2": 3, "AME_B3_over_B2": mp.nstr(mpf("8.481796284") / AME, 6), "AME_B4_over_B2": mp.nstr(mpf("28.295662378") / AME, 6)}
out["P4"] = {"production_2H_share_half_MeV": "1.139", "production_2H_share_one_MeV": "2.278", "err_share_one_pct": mp.nstr((mpf("2.27828") - AME) / AME * 100, 5)}
out["weights"] = {k: mp.nstr(v, 12) for k, v in weights.items()}
Path(__file__).with_suffix(".out.json").write_text(json.dumps(out, indent=1))
for c in out["cells"]: print(f"{c['unit']:13s} {c['weight']:18s} B={c['B_MeV']:>14s}  err={c['err_pct']}%")
print(out["P3"]); print(out["P4"]); print(out["weights"])
