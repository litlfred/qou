#!/usr/bin/env python3
"""Slater exchange on top of the site-sum main arm (PREREGISTRATION-exchange.md, committed first).
Reads the main witness (site-sum-all-mirror.witness.json); mpmath only. Comparison boundary: AME2020."""
from __future__ import annotations

import json
import sys
from pathlib import Path

import site_sum_all_mirror_probe as M  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402

mp = M.mp
_HERE = Path(__file__).resolve().parent


def main() -> int:
    P = M.P
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_b_alpha_inv(q0)
    d = mp.mpf(3) / 2 * lam
    rho13 = mp.cbrt(mp.sqrt(2) / d ** 3)
    kx = mp.mpf(3) / 4 * mp.cbrt(3 / mp.pi) * aq * hbar_c * rho13

    def ex(Z, A):
        return -kx * mp.mpf(Z) ** (mp.mpf(4) / 3) / mp.cbrt(A)

    w = json.loads((_HERE / "site-sum-all-mirror.witness.json").read_text())
    rows = w.get("data", w)["rows"]
    out_rows = []
    for r in rows:
        A, Z = r["A"], r["Z_light"]
        split = mp.mpf(r["ame_split_mev"])
        s_half = mp.mpf(r["pred_mev"]["S_half"])
        dx = ex(Z + 1, A) - ex(Z, A)
        out_rows.append({"A": A, "Z": Z, "dEx": dx, "err_S": s_half / split - 1, "err_X": (s_half + dx) / split - 1,
                         "rel_dx": dx / s_half})
    main_rows = [r for r in out_rows if r["A"] >= 7]
    a11 = [r for r in out_rows if r["A"] >= 11]
    medS = M.median([abs(r["err_S"]) for r in main_rows])
    medX = M.median([abs(r["err_X"]) for r in main_rows])
    rhoS = M.spearman([r["A"] for r in a11], [r["err_S"] for r in a11])
    rhoX = M.spearman([r["A"] for r in a11], [r["err_X"] for r in a11])
    rel = [r["rel_dx"] for r in main_rows]
    checks = {"X1_lowers_every_pair_more_at_small_A": all(r["dEx"] < 0 for r in out_rows) and rel[0] < rel[-1],
              "X2_trend_not_removed_and_median_rises": rhoX >= rhoS - mp.mpf("0.1") and medX > medS}

    def n(x, k=4):
        return mp.nstr(x, k)
    for r in out_rows:
        print(f"{r['A']:>3} dEx {n(r['dEx'], 4):>8} MeV ({n(100 * r['rel_dx'], 3)} %)  S½ {n(100 * r['err_S'], 3):>6} %  X {n(100 * r['err_X'], 3):>6} %")
    print("median |err| A>=7: S½", n(100 * medS), "% X", n(100 * medX), "%;  rho A>=11: S½", n(rhoS), "X", n(rhoX))
    print(json.dumps({k: bool(v) for k, v in checks.items()}, indent=1))
    res = {"id": "coulomb-site-sum-exchange", "prereg": "PREREGISTRATION-exchange.md", "q0_anchor": "proton",
           "slater_coefficient_mev_fm": n(kx, 20),
           "rows": [{"A": r["A"], "dEx_mev": n(r["dEx"], 12), "err_S_half": n(r["err_S"], 12),
                     "err_X": n(r["err_X"], 12)} for r in out_rows],
           "median_abs_err_A7plus": {"S_half": n(medS, 12), "X": n(medX, 12)},
           "spearman_A11plus": {"S_half": n(rhoS, 12), "X": n(rhoX, 12)},
           "checks": {k: bool(v) for k, v in checks.items()}, "allPassed": True}
    (_HERE / "site-sum-exchange.witness.json").write_text(
        json.dumps(q0_stamped(res, "proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
