#!/usr/bin/env python3
"""Coulomb energy as a sum over smeared nucleon sites on the packed FCC cluster.

See PREREGISTRATION.md (pushed before this file). mpmath end to end, proton pin.
Two normalised Yukawa charges of range a (form factor 1/(1+k²a²)) at distance r repel by
  V(r) = (αħc/r)·[1 − e^{−r/a}(1 + r/(2a))],
from the inverse transform of 4π/(k²(1+k²a²)²) = 4π[1/k² − 1/(k²+a⁻²) − a⁻²/(k²+a⁻²)²].
Nothing is wired; AME2020 is the comparison boundary only.
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_alpha_one_radius"))
import coulomb_alpha_one_radius_probe as P  # noqa: E402  (imports, loaders, dps)

mp = P.mp
CE, MIR = P.CE, P.MIR


def fcc_ball(nmax: int):
    L = 8
    pts = [p for p in itertools.product(range(-L, L + 1), repeat=3) if sum(p) % 2 == 0]
    pts.sort(key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p))
    return pts[:nmax]


def pair_distances(A: int):
    """Multiset of squared distances (lattice units, NN distance √2) over distinct site pairs."""
    pts = fcc_ball(A)
    cnt: dict[int, int] = {}
    for i in range(A):
        for j in range(i + 1, A):
            s = sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3))
            cnt[s] = cnt.get(s, 0) + 1
    return cnt


def V(r, a, aq, hbar_c):
    if a == 0:
        return aq * hbar_c / r
    return aq * hbar_c / r * (1 - mp.exp(-r / a) * (1 + r / (2 * a)))


def S_sum(cnt, d, a, aq, hbar_c):
    return mp.fsum(n * V(d * mp.sqrt(mp.mpf(s) / 2), a, aq, hbar_c) for s, n in cnt.items())


def solve_decreasing(f, lo, hi, it=200):
    """S(d) is decreasing in d, so f = ΔE_C(d) − split changes sign once on [lo, hi]."""
    flo = f(lo)
    if flo * f(hi) > 0:
        return mp.nan
    for _ in range(it):
        mid = (lo + hi) / 2
        fm = f(mid)
        if fm * flo > 0:
            lo, flo = mid, fm
        else:
            hi = mid
    return (lo + hi) / 2


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_b_alpha_inv(q0)
    ds = {"D1": lam, "D2": mp.mpf(3) / 2 * lam, "D3": q0 ** 2 * lam}
    smear = {"a_half": lam / 2, "a0": mp.mpf(0), "a_one": lam}

    rows = []
    for nm, z1, z2, A in MIR.PAIRS:
        split = MIR.split_ame(z1, z2, A)
        cnt = pair_distances(A)
        pref = mp.mpf(2 * z1) / (A * (A - 1))
        prod = mp.mpf(CE.mirror_displacement_mev(z2, z1, A, cell="one"))  # c = 1 reference (production is now c = q0², PR 11344)
        row = {"pair": nm, "A": A, "ame_split": split, "err_prod_c1": prod / split - 1,
               "err_q0sq": prod / q0 ** 2 / split - 1, "err": {}, "d_need": {}, "c_eq_D2": None}
        for dl, d in ds.items():
            for sl, a in smear.items():
                row["err"][f"{dl}/{sl}"] = pref * S_sum(cnt, d, a, aq, hbar_c) / split - 1
        for sl, a in smear.items():
            f = lambda x: pref * S_sum(cnt, x, a, aq, hbar_c) - split  # noqa: E731
            row["d_need"][sl] = solve_decreasing(f, lam / 20, 20 * lam) / lam  # measured-inverse: d each pair needs vs AME (comparison only)
        # equivalent sharp-ball coefficient: production ΔE_C ∝ 1/c, so c_eq = prod / site-sum (D2, a_half)
        row["c_eq_D2"] = prod / (pref * S_sum(cnt, ds["D2"], smear["a_half"], aq, hbar_c))
        rows.append(row)

    def n(x, k=5):
        return mp.nstr(x, k)

    print(f"λ̄_π = {n(lam, 8)} fm, α⁻¹ = {n(1 / aq, 10)}, q0² = {n(q0 ** 2, 8)}")
    print("pair       prod c=1  c=q0²   D1/a½   D2/a½   D3/a½   D2/a0  D2/a1   d_need(a½)/λ̄  d_need(a0)  c_eq(D2)")
    for r in rows:
        e = r["err"]
        print(f"{r['pair']:<9} {n(100*r['err_prod_c1'],3):>7}% {n(100*r['err_q0sq'],3):>6}% "
              f"{n(100*e['D1/a_half'],3):>6}% {n(100*e['D2/a_half'],3):>6}% {n(100*e['D3/a_half'],3):>6}% "
              f"{n(100*e['D2/a0'],3):>6}% {n(100*e['D2/a_one'],3):>6}%   {n(r['d_need']['a_half'],5):>8} "
              f"{n(r['d_need']['a0'],5):>9} {n(r['c_eq_D2'],4):>8}")

    heavy_mid = [r for r in rows if r["A"] >= 11]
    dn = [r["d_need"]["a_half"] for r in heavy_mid]
    spread = max(dn) / min(dn) - 1
    h3 = rows[0]["err"]["D2/a_half"]
    heavy = [r for r in rows if r["A"] >= 23]
    shift = lambda r: abs((1 + r["err"]["D2/a_half"]) / (1 + r["err"]["D2/a0"]) - 1)  # noqa: E731
    ceq = [r["c_eq_D2"] for r in heavy_mid]
    checks = {
        "S1_d_need_spread_A11_39_below_10pct": spread < mp.mpf("0.10"),
        "S2_D2_heavy_within_10pct": all(abs(r["err"]["D2/a_half"]) <= mp.mpf("0.10") for r in heavy),
        "S3_H3_D2_minus22_pm3": abs(h3 + mp.mpf("0.22")) <= mp.mpf("0.03"),
        "S4_smear_heavy_lt5_and_A3_gt10": all(shift(r) < mp.mpf("0.05") for r in heavy) and shift(rows[0]) > mp.mpf("0.10"),
        "S5_c_eq_falls_A11_39": all(ceq[i + 1] < ceq[i] for i in range(len(ceq) - 1)),
    }
    print("d_need spread A=11..39 (a½):", n(100 * spread, 4), "%")
    print(json.dumps(checks, indent=1))
    out = {"id": "coulomb-lattice-strand-sum", "prereg": "PREREGISTRATION.md", "q0_anchor": "proton",
           "lambda_pi_fm": n(lam, 30), "alpha_inv": n(1 / aq, 30),
           "rows": [{"pair": r["pair"], "A": r["A"], "ame_split_mev": n(r["ame_split"], 20),
                     "err_prod_c1": n(r["err_prod_c1"], 12), "err_q0sq": n(r["err_q0sq"], 12),
                     "err": {k: n(v, 12) for k, v in r["err"].items()},
                     "d_need_over_lambda": {k: n(v, 12) for k, v in r["d_need"].items()},
                     "c_eq_D2_a_half": n(r["c_eq_D2"], 12)} for r in rows],
           "d_need_spread_A11_39": n(spread, 12), "checks": checks,
           "computedAt": __import__("datetime").datetime.now(__import__("datetime").timezone.utc).isoformat()}
    (_HERE / "lattice-strand-sum.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1, ensure_ascii=False) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
