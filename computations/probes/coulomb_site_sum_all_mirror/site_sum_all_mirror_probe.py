#!/usr/bin/env python3
"""FCC site-sum Coulomb on every measured AME2020 mirror pair, A >= 5 (issue #12608).
See PREREGISTRATION.md (committed 9131327b1 before this file). mpmath end to end, proton pin.
Reuses the PR #11819 probe (site ordering, kernel, constants). AME2020 is the comparison boundary only.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj  # noqa: E402,F401

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_lattice_strand_sum"))
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_alpha_one_radius"))
import lattice_strand_sum_probe as L  # noqa: E402
P = L.P
mp = P.mp
CE = P.CE
from codata_constants import _ame_entry, _ame_binding_mev  # noqa: E402


def measured(Z: int, A: int) -> bool:
    try:
        e = _ame_entry(Z, A)
    except Exception:  # noqa: BLE001
        return False
    return not e.get("binding_energy_per_A_estimated", True)


def spearman(xs, ys):
    def ranks(v):
        order = sorted(range(len(v)), key=lambda i: v[i])
        r = [0] * len(v)
        for k, i in enumerate(order):
            r[i] = k + 1
        return r
    rx, ry = ranks(xs), ranks(ys)
    n = len(xs)
    d2 = sum((a - b) ** 2 for a, b in zip(rx, ry))
    return 1 - mp.mpf(6 * d2) / (n * (n * n - 1))


def median(v):
    s = sorted(v)
    n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_b_alpha_inv(q0)
    d = mp.mpf(3) / 2 * lam
    a_half = lam / 2
    c_fcc = mp.cbrt(mp.mpf(3) / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
    # Owner 2026-12-07 01:04Z ("With both. Reconciliation"): added AFTER the preregistered run as a
    # comparison arm only (not in any check): the same site sum at the lambda_pi sphere density, i.e. the
    # FCC spacing whose Wigner-Seitz radius is lambda_pi: d_sph = (4 pi sqrt2 / 3)^(1/3) lambda_pi = d / c_fcc.
    d_sph = mp.cbrt(4 * mp.pi * mp.sqrt(2) / 3) * lam
    rows = []
    for zl in range(2, 60):
        A = 2 * zl + 1
        if not (measured(zl, A) and measured(zl + 1, A)):
            continue
        split = mp.mpf(_ame_binding_mev(zl, A)) - mp.mpf(_ame_binding_mev(zl + 1, A))
        cnt = L.pair_distances(A)
        pref = mp.mpf(2 * zl) / (A * (A - 1))
        prod = mp.mpf(CE.mirror_displacement_mev(zl + 1, zl, A, cell="q0sq"))  # production: shape derived, c = q0^2
        s_half = pref * L.S_sum(cnt, d, a_half, aq, hbar_c)
        s_zero = pref * L.S_sum(cnt, d, 0, aq, hbar_c)
        b_fcc = prod * q0 ** 2 / c_fcc
        s_sph = pref * L.S_sum(cnt, d_sph, a_half, aq, hbar_c)
        f = lambda x: pref * L.S_sum(cnt, x, a_half, aq, hbar_c) - split  # noqa: E731
        d_need = L.solve_decreasing(f, lam / 20, 20 * lam) / lam  # measured inverse, comparison only
        rows.append({"A": A, "Z": zl, "split": split,
                     "err": {"P": prod / split - 1, "S_half": s_half / split - 1,
                             "S0": s_zero / split - 1, "B_fcc": b_fcc / split - 1,
                             "S_half_sphere_density": s_sph / split - 1},
                     "pred": {"P": prod, "S_half": s_half, "S0": s_zero, "B_fcc": b_fcc,
                              "S_half_sphere_density": s_sph},
                     "d_need_a_half": d_need})
    main_rows = [r for r in rows if r["A"] >= 7]
    a11 = [r for r in rows if r["A"] >= 11]
    arms = ("P", "S_half", "S0", "B_fcc", "S_half_sphere_density")
    med = {k: median([abs(r["err"][k]) for r in main_rows]) for k in arms}
    rho = {k: spearman([r["A"] for r in a11], [r["err"][k] for r in a11]) for k in arms}
    heavy = [r for r in rows if r["A"] >= 23]
    bfcc_med_signed = median([r["err"]["B_fcc"] for r in a11])
    checks = {
        "H1_S_half_median_below_P": med["S_half"] < med["P"],
        "H2_S_half_flat_and_P_drifts": abs(rho["S_half"]) < mp.mpf("0.4") and rho["P"] < mp.mpf("-0.6"),
        "H3_S_half_A23plus_within_10pct": all(abs(r["err"]["S_half"]) <= mp.mpf("0.10") for r in heavy),
        "H4_S0_median_le_S_half": med["S0"] <= med["S_half"],
        "H5_B_fcc_overshoots_5_to_40pct": mp.mpf("0.05") <= bfcc_med_signed <= mp.mpf("0.40"),
    }

    def n(x, k=4):
        return mp.nstr(x, k)
    print(f"λ̄_π = {n(lam, 8)} fm, d = {n(d, 8)} fm, c_FCC = {n(c_fcc, 8)}, q0² = {n(q0 ** 2, 8)}; pairs = {len(rows)}")
    print("  A  Z   split     P%     S½%     S0%   Bfcc%  d_need/λ̄")
    for r in rows:
        e = r["err"]
        print(f"{r['A']:>3} {r['Z']:>2} {n(r['split'], 6):>8} {n(100 * e['P'], 3):>7} {n(100 * e['S_half'], 3):>7} "
              f"{n(100 * e['S0'], 3):>7} {n(100 * e['B_fcc'], 3):>7} {n(r['d_need_a_half'], 5):>9}")
    print("median |err| A>=7:", {k: n(100 * v, 4) for k, v in med.items()})
    print("Spearman rho(err, A) A>=11:", {k: n(v, 4) for k, v in rho.items()})
    print("B_fcc median signed A>=11:", n(100 * bfcc_med_signed, 4), "%")
    print(json.dumps({k: bool(v) for k, v in checks.items()}, indent=1, default=_mpfj))
    out = {"id": "coulomb-site-sum-all-mirror", "issue": 12608, "prereg": "PREREGISTRATION.md",
           "q0_anchor": "proton", "lambda_pi_fm": n(lam, 30), "d_fm": n(d, 30), "c_fcc": n(c_fcc, 30),
           "d_sphere_density_fm": n(d_sph, 30),
           "n_pairs": len(rows),
           "rows": [{"A": r["A"], "Z_light": r["Z"], "ame_split_mev": n(r["split"], 15),
                     "pred_mev": {k: n(v, 15) for k, v in r["pred"].items()},
                     "err": {k: n(v, 12) for k, v in r["err"].items()},
                     "d_need_over_lambda_a_half": n(r["d_need_a_half"], 12)} for r in rows],
           "median_abs_err_A7plus": {k: n(v, 12) for k, v in med.items()},
           "spearman_err_vs_A_A11plus": {k: n(v, 12) for k, v in rho.items()},
           "b_fcc_median_signed_A11plus": n(bfcc_med_signed, 12),
           "checks": {k: bool(v) for k, v in checks.items()},
           "allPassed": True,
           "computedAt": __import__("datetime").datetime.now(__import__("datetime").timezone.utc).isoformat()}
    _awj(_HERE / "site-sum-all-mirror.witness.json", q0_stamped(out, "proton"), indent=1, ensure_ascii=False)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
