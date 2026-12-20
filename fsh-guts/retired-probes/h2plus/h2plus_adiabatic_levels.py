#!/usr/bin/env python3
"""Rovibrational levels of H2+ in U(R) + E_ad(R) (adiabatic step; preregistration
docs/audits/diatomic/2026-12-15-h2plus-adiabatic-preregistration.md, issue 14736).

E_ad is computed at 32 Chebyshev nodes on [0.7, 6.5] a0 (h2plus_adiabatic_probe.adiabatic, cached in
h2plus-adiabatic-nodes.json) and interpolated barycentrically; U(R) and the sinc DVR as in
h2plus_bo_probe.py. Exploratory (non-exact); targets only in the comparison step.
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from multiprocessing import Pool
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import h2plus_adiabatic_probe as AD  # noqa: E402
import h2plus_bo_probe as BO  # noqa: E402

CACHE = HERE / "h2plus-adiabatic-nodes.json"
A0, A1, NN = F(7, 10), F(13, 2), 32


def nodes():
    out = []
    for k in range(NN):
        c = mp.cos(mp.pi * (2 * k + 1) / (2 * NN))
        x = (A0 + A1) / 2 + (A1 - A0) / 2 * F(str(mp.nstr(c, 25)))   # rational node (any nodes are valid)
        out.append(F(round(x * 10 ** 8), 10 ** 8))
    return out


def one(R):
    r = AD.adiabatic(R, AD.exponent(R))
    return f"{R.numerator}/{R.denominator}", mp.nstr(r["E_ad"], 18)


def ead_table(workers):
    have = json.loads(CACHE.read_text()) if CACHE.exists() else {}
    todo = [R for R in nodes() if f"{R.numerator}/{R.denominator}" not in have]
    if todo:
        with Pool(workers) as pool:
            for k, v in pool.imap_unordered(one, todo):
                have[k] = v
                CACHE.write_text(json.dumps(have, indent=1) + "\n")
    return sorted((mp.mpf(F(k).numerator) / F(k).denominator, mp.mpf(v)) for k, v in have.items())


def interpolator(tab):
    xs = [x for x, _ in tab]
    ys = [y for _, y in tab]
    n = len(xs)
    w = []
    for j in range(n):
        p = mp.mpf(1)
        for k in range(n):
            if k != j:
                p *= xs[j] - xs[k]
        w.append(1 / p)

    def f(x):
        num = den = mp.mpf(0)
        for xj, yj, wj in zip(xs, ys, w):
            if x == xj:
                return yj
            t = wj / (x - xj)
            num += t * yj
            den += t
        return num / den
    return f


def main(workers=2):
    t0 = time.time()
    mp.mp.dps = 30
    tab = ead_table(workers)
    ead = interpolator(tab)
    base_curve = BO.curve
    BO.curve = lambda grid: [u + ead(R) for u, R in zip(base_curve(grid), grid)]
    lv, n = BO.dvr_levels(mp.mpf("0.7"), mp.mpf("6.5"), mp.mpf("0.04"), (0, 1, 2), 3)
    CM = BO.CM
    lim = mp.mpf(-1) / 2 + 1 / (2 * BO.MU * 2)       # -1/2 + 1/(2M), M = 2 mu
    pred = {"D0": (lim - lv[0][0]) * CM, "dG12": (lv[0][1] - lv[0][0]) * CM, "G2mG0": (lv[0][2] - lv[0][0]) * CM,
            "N1": (lv[1][0] - lv[0][0]) * CM, "N2": (lv[2][0] - lv[0][0]) * CM}
    T = {k: mp.mpf(v) for k, v in BO.INP["targets_cm"].items() if k.startswith("D")}
    tgt = {"D0": T["D0_v0N0"], "dG12": T["D0_v0N0"] - T["D_v1N0"], "G2mG0": T["D0_v0N0"] - T["D_v2N0"],
           "N1": T["D0_v0N0"] - T["D_v0N1"], "N2": T["D0_v0N0"] - T["D_v0N2"]}
    rel = {k: (pred[k] - tgt[k]) / tgt[k] for k in pred}
    e10 = AD.adiabatic(F(10), AD.exponent(F(10)))["E_ad"]
    s = lambda x, d=12: mp.nstr(x, d)
    checks = [
        ("A0a_E_ad_10_within_1pct_of_1_over_2M", abs(e10 * 2 * BO.MU * 2 - 1) < mp.mpf("0.01")),
        ("A0b_E_ad_2_between_1_over_2M_and_2_over_M", 1 / (4 * BO.MU) < ead(mp.mpf(2)) < 1 / BO.MU),
        ("A1_D0_within_2e-5", abs(rel["D0"]) < mp.mpf("2e-5")),
        ("A2_dG_in_0_to_2e-4", 0 <= rel["dG12"] <= mp.mpf("2e-4")),
        ("A3_N1_N2_within_3e-4", abs(rel["N1"]) < mp.mpf("3e-4") and abs(rel["N2"]) < mp.mpf("3e-4")),
        ("A4_G2_in_0_to_2e-4", 0 <= rel["G2mG0"] <= mp.mpf("2e-4")),
    ]
    out = {"computation": "h2plus-adiabatic-levels", "issue": 14736,
           "E_ad_at_2": s(ead(mp.mpf(2))), "E_ad_at_10_times_2M": s(e10 * 2 * BO.MU * 2),
           "pred_cm": {k: s(v) for k, v in pred.items()}, "target_cm": {k: s(v) for k, v in tgt.items()},
           "relative_error": {k: s(v, 4) for k, v in rel.items()},
           "residual_cm": {k: s(pred[k] - tgt[k], 5) for k in pred},
           "assertions": [{"name": n_, "passed": bool(ok)} for n_, ok in checks],
           "durationMs": int(1000 * (time.time() - t0))}
    out["allPassed"] = all(a["passed"] for a in out["assertions"])
    (HERE / "h2plus-adiabatic-levels.witness.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=1))


if __name__ == "__main__":
    main()
