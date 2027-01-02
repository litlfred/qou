#!/usr/bin/env python3
"""FCC lattice Green function as the kernel of the Coulomb site sum. See PREREGISTRATION.md (pushed first).

mpmath only (dps 20). Coulomb column used: corpus `coulomb_energy_mev` through
`mirror_displacement_mev` (c=1 reference). The belt-table lattice column `coul_beta_MeV` is NOT used.
Nothing wired; AME2020 is the comparison boundary only.
"""
from __future__ import annotations
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_HERE))
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_lattice_strand_sum"))
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_alpha_one_radius"))
import lgf  # noqa: E402
import lattice_strand_sum_probe as L  # noqa: E402
P = L.P
mp = P.mp
set_compute_dps(18)
_cache: dict = {}


_G = json.loads((_HERE / "g_classes.json").read_text())  # from precompute_G.py (mpmath dps 18)


def Gc(c):
    c = tuple(sorted(abs(k) for k in c))
    if c not in _cache:
        _cache[c] = mp.mpf(_G[str(c)])
    return _cache[c]


def classes(A):
    pts = L.fcc_ball(A)
    cnt: dict = {}
    for i in range(A):
        for j in range(i + 1, A):
            c = tuple(sorted(abs(pts[i][k] - pts[j][k]) for k in range(3)))
            cnt[c] = cnt.get(c, 0) + 1
    return cnt


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)
    ds = {"D1": lam, "D2": mp.mpf(3) / 2 * lam, "D3": q0 ** 2 * lam}

    # L1 Poisson checks: sum_nn (G(x)-G(x+e)) = 12 delta, in cube normalisation (G(0)-mean_nn G = 1)
    nn = [(a, b, 0) for a in (1, -1) for b in (1, -1)] + [(a, 0, b) for a in (1, -1) for b in (1, -1)] + [(0, a, b) for a in (1, -1) for b in (1, -1)]
    def poisson_resid(x):
        s = mp.fsum(Gc(tuple(x[k] + e[k] for k in range(3))) for e in nn) / 12
        return Gc(x) - s - (1 if tuple(x) == (0, 0, 0) else 0)
    p_res = {"(0,0,0)": poisson_resid((0, 0, 0)), "(1,1,0)": poisson_resid((1, 1, 0))}
    l1 = max(abs(v) for v in p_res.values()) < mp.mpf("1e-10")
    # L2 kernel ratio K/(1/r) at fixed d: ratio = (2pi/3) G r_int
    def ratio(c):
        return 2 * mp.pi / 3 * Gc(c) * mp.sqrt(sum(mp.mpf(k) ** 2 for k in c))
    r_nn, r_far = ratio((0, 1, 1)), ratio((2, 2, 4))
    l2 = abs(r_nn - 1) <= mp.mpf("0.10") and abs(r_far - 1) <= mp.mpf("0.015")

    rows = []
    for nm, z1, z2, A in L.MIR.PAIRS:
        split = L.MIR.split_ame(z1, z2, A)
        cnt = classes(A)
        pref = mp.mpf(2 * z1) / (A * (A - 1))
        S_int = mp.fsum(n * Gc(c) for c, n in cnt.items())          # sum of G over pairs (integer coords)
        S_inv = mp.fsum(n / mp.sqrt(sum(mp.mpf(k) ** 2 for k in c)) for c, n in cnt.items())  # sum 1/r_int
        row = {"pair": nm, "A": A, "ame": split, "err_lgf": {}, "err_pt": {}, "d_need_lgf": None, "d_need_pt": None}
        for dl, d in ds.items():
            kk = aq * hbar_c * mp.sqrt(2) / d
            e_lgf = pref * kk * (2 * mp.pi / 3) * S_int
            e_pt = pref * kk * S_inv
            row["err_lgf"][dl] = e_lgf / split - 1
            row["err_pt"][dl] = e_pt / split - 1
        # energy proportional to 1/d: d needed = d0 * E(d0)/split
        d0 = ds["D2"]
        row["d_need_lgf"] = d0 * (row["err_lgf"]["D2"] + 1) / lam
        row["d_need_pt"] = d0 * (row["err_pt"]["D2"] + 1) / lam
        rows.append(row)

    n = lambda x, k=5: mp.nstr(x, k)
    print(f"Coulomb column: coulomb_energy_mev via mirror_displacement_mev (c=1); belt lattice column coul_beta_MeV not used")
    print("Poisson residuals:", {k: n(v, 3) for k, v in p_res.items()}, "| K/(1/r) NN:", n(r_nn, 6), " (2,2,4):", n(r_far, 6))
    print("pair       LGF D2   pt D2    LGF D1   LGF D3   d_need LGF/lam  d_need pt/lam")
    for r in rows:
        print(f"{r['pair']:<9} {n(100*r['err_lgf']['D2'],3):>7}% {n(100*r['err_pt']['D2'],3):>7}% "
              f"{n(100*r['err_lgf']['D1'],3):>7}% {n(100*r['err_lgf']['D3'],3):>7}%  {n(r['d_need_lgf'],5):>9} {n(r['d_need_pt'],5):>9}")
    heavy = [r for r in rows if r["A"] >= 23]
    med = lambda key: sorted(abs(r["err_" + key]["D2"]) for r in rows)[len(rows) // 2 - 1: len(rows) // 2 + 1]
    medv = lambda key: (med(key)[0] + med(key)[1]) / 2
    sp = lambda key: (lambda v: max(v) / min(v) - 1)([r["d_need_" + key] for r in rows if r["A"] >= 13])
    checks = {
        "L1_poisson_1e-10": l1,
        "L2_kernel_ratio_NN_in_0.9_1.1_and_far_1.5pct": l2,
        "L3a_heavy_within_10pct": all(abs(r["err_lgf"]["D2"]) <= mp.mpf("0.10") for r in heavy),
        "L3b_median_within_2pp_of_pt_arm": abs(medv("lgf") - medv("pt")) < mp.mpf("0.02"),
        "L4_d_need_spread_A13_39_lt_6pct": sp("lgf") < mp.mpf("0.06"),
    }
    print("median |err| LGF / pt:", n(100 * medv("lgf"), 4), n(100 * medv("pt"), 4), "% ; d_need spread A>=13 LGF / pt:", n(100 * sp("lgf"), 4), n(100 * sp("pt"), 4), "%")
    print(json.dumps(checks, indent=1))
    out = {"id": "coulomb-fcc-lgf-site-sum", "prereg": "PREREGISTRATION.md", "q0_anchor": "proton",
           "coulomb_column": "coulomb_energy_mev (mirror_displacement_mev, c=1); coul_beta_MeV not used",
           "poisson_residuals": {k: n(v, 6) for k, v in p_res.items()}, "ratio_NN": n(r_nn, 15), "ratio_2_2_4": n(r_far, 15),
           "G_classes": {str(k): n(v, 18) for k, v in sorted(_cache.items())},
           "rows": [{"pair": r["pair"], "A": r["A"], "err_lgf": {k: n(v, 12) for k, v in r["err_lgf"].items()},
                     "err_point_1_over_r": {k: n(v, 12) for k, v in r["err_pt"].items()},
                     "d_need_over_lambda_lgf": n(r["d_need_lgf"], 12), "d_need_over_lambda_point": n(r["d_need_pt"], 12)} for r in rows],
           "checks": checks}
    (_HERE / "lgf-site-sum.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
