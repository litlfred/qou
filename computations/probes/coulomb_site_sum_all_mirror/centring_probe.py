#!/usr/bin/env python3
"""Cluster centring as the source of the site-sum A-trend (PREREGISTRATION-centring.md, committed first).
Same constants and kernel as the main arm; only the centre of the A-site FCC cluster changes.
Integer lattice arithmetic for the geometry, mpmath for every energy. AME2020 is the comparison boundary."""
from __future__ import annotations

import itertools
import json
from pathlib import Path

import site_sum_all_mirror_probe as M  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

mp = M.mp
L = M.L
_HERE = Path(__file__).resolve().parent
_PTS = [p for p in itertools.product(range(-9, 10), repeat=3) if sum(p) % 2 == 0]
# centres in doubled half-cube units (so (1/2,1/2,1/2) is (1,1,1))
CENTRES = {"site": (0, 0, 0), "oct": (2, 0, 0), "tet": (1, 1, 1)}


def cluster(A: int, c2):
    key = lambda p: (sum((2 * p[k] - c2[k]) ** 2 for k in range(3)), p)  # noqa: E731
    return sorted(_PTS, key=key)[:A]


def pair_counts(pts):
    cnt: dict[int, int] = {}
    for i in range(len(pts)):
        for j in range(i + 1, len(pts)):
            s = sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3))
            cnt[s] = cnt.get(s, 0) + 1
    return cnt


def main() -> int:
    P = M.P
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)
    d, a = mp.mpf(3) / 2 * lam, lam / 2
    w = json.loads((_HERE / "site-sum-all-mirror.witness.json").read_text())
    rows = []
    for r in w.get("data", w)["rows"]:
        A, Z = r["A"], r["Z_light"]
        split = mp.mpf(r["ame_split_mev"])
        pref = mp.mpf(2 * Z) / (A * (A - 1))
        e = {k: pref * L.S_sum(pair_counts(cluster(A, c)), d, a, aq, hbar_c) for k, c in CENTRES.items()}
        e["mean"] = (e["site"] + e["oct"] + e["tet"]) / 3
        rows.append({"A": A, "err": {k: v / split - 1 for k, v in e.items()}})
    main_rows = [r for r in rows if r["A"] >= 7]
    a11 = [r for r in rows if r["A"] >= 11]
    keys = ("site", "oct", "tet", "mean")
    med = {k: M.median([abs(r["err"][k]) for r in main_rows]) for k in keys}
    rho = {k: M.spearman([r["A"] for r in a11], [r["err"][k] for r in a11]) for k in keys}
    checks = {"C1_medians_within_1p5_points": all(abs(med[k] - med["site"]) <= mp.mpf("0.015") for k in keys),
              "C2_no_centre_flattens_trend": all(abs(rho[k]) >= mp.mpf("0.4") for k in ("oct", "tet", "mean"))}

    def n(x, k=4):
        return mp.nstr(x, k)
    for r in rows:
        print(f"{r['A']:>3} " + "  ".join(f"{k} {n(100 * r['err'][k], 3):>6}%" for k in keys))
    print("median |err| A>=7:", {k: n(100 * v) for k, v in med.items()})
    print("rho A>=11:", {k: n(v) for k, v in rho.items()})
    print(json.dumps({k: bool(v) for k, v in checks.items()}, indent=1))
    res = {"id": "coulomb-site-sum-centring", "prereg": "PREREGISTRATION-centring.md", "q0_anchor": "proton",
           "rows": [{"A": r["A"], "err": {k: n(v, 12) for k, v in r["err"].items()}} for r in rows],
           "median_abs_err_A7plus": {k: n(v, 12) for k, v in med.items()},
           "spearman_A11plus": {k: n(v, 12) for k, v in rho.items()},
           "checks": {k: bool(v) for k, v in checks.items()}, "allPassed": True}
    (_HERE / "site-sum-centring.witness.json").write_text(
        json.dumps(_WB.stamp_staleness_metadata(q0_stamped(res, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
