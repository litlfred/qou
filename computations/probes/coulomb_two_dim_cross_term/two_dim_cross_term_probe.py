#!/usr/bin/env python3
"""Two-dimensional representation cross term in the Coulomb channel. See PREREGISTRATION.md (pushed first).

T1: strand triangle charges (2/3,2/3,-1/3) = 1/3(1,1,1) + v, v in the 2-dim irrep of S_3.
    Arm I: odd strand S_3-averaged (1/9 per pair). Arm L: odd strand locked. Point sites are the baseline.
T2: uniform-ball Dirac exchange. mpmath end to end, proton pin. Nothing wired; AME2020 comparison only."""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_lattice_strand_sum"))
import lattice_strand_sum_probe as L  # noqa: E402
P = L.P
mp, CE, MIR = P.mp, P.CE, P.MIR


def vecs():
    e1 = [1 / mp.sqrt(2), -1 / mp.sqrt(2), 0]
    e2 = [1 / mp.sqrt(6), 1 / mp.sqrt(6), -2 / mp.sqrt(6)]
    return e1, e2


def triangle(s):
    e1, e2 = vecs()
    rho = s / mp.sqrt(3)
    return [[rho * (mp.cos(2 * mp.pi * k / 3) * e1[i] + mp.sin(2 * mp.pi * k / 3) * e2[i]) for i in range(3)] for k in range(3)]


def S_pairs(A, d, tri, q):
    pts = L.fcc_ball(A)
    sc = d / mp.sqrt(2)
    tot = mp.mpf(0)
    for i in range(A):
        for j in range(i + 1, A):
            R = [sc * (pts[i][k] - pts[j][k]) for k in range(3)]
            for a in range(3):
                for b in range(3):
                    r = mp.sqrt(sum((R[k] + tri[a][k] - tri[b][k]) ** 2 for k in range(3))) if tri else mp.sqrt(sum(x * x for x in R))
                    tot += q[a] * q[b] / r
                    if not tri:
                        break
                if not tri:
                    break
    return tot


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)
    d = mp.mpf(3) / 2 * lam
    third = mp.mpf(1) / 3
    qI = [third] * 3
    qL = [-third, 2 * third, 2 * third]
    rows = []
    for nm, z1, z2, A in MIR.PAIRS:
        split = MIR.split_ame(z1, z2, A)
        pref = mp.mpf(2 * z1) / (A * (A - 1)) * aq * hbar_c
        base = pref * S_pairs(A, d, None, [1]) / split - 1
        arms = {}
        for s_lab, s in (("s=l/4", lam / 4), ("s=l/2", lam / 2), ("s=l", lam)):
            tri = triangle(s)
            arms[s_lab] = {"I": pref * S_pairs(A, d, tri, qI) / split - 1, "L": pref * S_pairs(A, d, tri, qL) / split - 1}
        # T2 Dirac exchange on production radius (c = q0^2)
        R = CE.nuclear_radius_fm(A, "q0sq")
        def Eex(Z):
            rho = 3 * mp.mpf(Z) / (4 * mp.pi * R ** 3)
            return -(mp.mpf(3) / 4) * (3 / mp.pi) ** (mp.mpf(1) / 3) * aq * hbar_c * Z * rho ** (mp.mpf(1) / 3)
        prod = mp.mpf(CE.mirror_displacement_mev(z2, z1, A, cell="q0sq"))
        ex_shift = Eex(z2) - Eex(z1)
        self_term = mp.mpf(3) / 5 * aq * hbar_c / R  # per proton, removed by Z(Z-1) vs Z^2
        rows.append({"pair": nm, "A": A, "base_point": base, "arms": arms, "prod_err": prod / split - 1,
                     "ex_shift_over_split": ex_shift / split, "ex_over_self_Zlo": Eex(z1) / (-z1 * self_term)})
    n = lambda x, k=4: mp.nstr(x, k)  # noqa: E731
    print("pair   base(pt)  I(l/4) L(l/4)  I(l/2) L(l/2)   I(l) L(l)   prod(c=q0^2) exchange/split  ex/self")
    for r in rows:
        a = r["arms"]
        print(f"{r['pair']:<8}{n(100*r['base_point'],3):>7}% " + " ".join(f"{n(100*a[k][m],3):>7}%" for k in a for m in "IL")
              + f"  {n(100*r['prod_err'],3):>7}% {n(100*r['ex_shift_over_split'],3):>8}% {n(r['ex_over_self_Zlo'],3):>6}")
    h3 = rows[0]
    chk = {"E1_I_A3_within_5pct": abs(h3["arms"]["s=l/2"]["I"] - h3["base_point"]) < mp.mpf("0.05"),
           "E2_L_A3_within_5pct": abs(h3["arms"]["s=l/2"]["L"] - h3["base_point"]) < mp.mpf("0.05"),
           "E3_exchange_gt_10x_T1": all(abs(r["ex_shift_over_split"]) > 10 * abs(r["arms"]["s=l/2"]["L"] - r["base_point"]) for r in rows)}
    print(chk)
    out = {"id": "coulomb-two-dim-cross-term", "prereg": "PREREGISTRATION.md", "lambda_pi_fm": n(lam, 30), "checks": chk,
           "rows": [{"pair": r["pair"], "A": r["A"], "base_point": n(r["base_point"], 12),
                     "arms": {s: {k: n(v, 12) for k, v in d_.items()} for s, d_ in r["arms"].items()},
                     "prod_err": n(r["prod_err"], 12), "exchange_shift_over_split": n(r["ex_shift_over_split"], 12),
                     "exchange_over_self": n(r["ex_over_self_Zlo"], 12)} for r in rows]}
    (_HERE / "two-dim-cross-term.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
