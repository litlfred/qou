#!/usr/bin/env python3
"""Second-order isospin mixing from the site-dependent isovector Coulomb field. See PREREGISTRATION.md (pushed first).
mpmath, proton pin. Nothing wired."""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parents[2] / "computations" / "probes" / "coulomb_lattice_strand_sum"))
import lattice_strand_sum_probe as L  # noqa: E402
P = L.P
mp, MIR = P.mp, P.MIR
DELTA = mp.mpf("0.018985")  # MeV, corpus g(w10-w01) at g=E0 (two-coupling audit); the only corpus T-gap scale


def field_var(A, d, ahc):
    pts = L.fcc_ball(A); sc = d / mp.sqrt(2)
    U = []
    for i in range(A):
        s = mp.mpf(0)
        for j in range(A):
            if j != i:
                r = sc * mp.sqrt(sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3)))
                s += ahc / r
        U.append(s / 2)
    m = mp.fsum(U) / A
    return mp.fsum((u - m) ** 2 for u in U)


def main():
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    ahc = hbar_c / P.ALPHA.solve_form_c_alpha_inv(q0)
    d = mp.mpf(3) / 2 * lam
    rows = []
    for nm, z1, z2, A in MIR.PAIRS:
        split = MIR.split_ame(z1, z2, A)
        sv = field_var(A, d, ahc)
        out = {"pair": nm, "A": A, "sumvar": sv}
        for tag, Z in (("lo", z1), ("hi", z2)):
            p = mp.mpf(Z) / A
            out["N_" + tag] = p * (1 - p) * sv
        out["mix_ratio"] = out["N_lo"] / DELTA ** 2
        out["E2_lo"] = -out["N_lo"] / DELTA
        out["E2_mirror_over_split"] = (out["E2_lo"] - (-out["N_hi"] / DELTA)) / split
        out["Delta_need_for_1pct_of_split"] = abs(out["N_lo"] - out["N_hi"]) / (mp.mpf("0.01") * split)  # comparison inverse only
        out["Delta_full_E2_equals_split"] = out["N_lo"] / split
        rows.append(out)
    n = lambda x, k=4: mp.nstr(x, k)  # noqa: E731
    print("pair    sum dU^2 (MeV^2)  N_lo   N_A/Delta^2   E2_lo(MeV)  mirror E2/split   Delta so E2_lo=split")
    for r in rows:
        print(f"{r['pair']:<9}{n(r['sumvar'],4):>10} {n(r['N_lo'],4):>9} {n(r['mix_ratio'],4):>11} {n(r['E2_lo'],4):>11} {n(r['E2_mirror_over_split'],4):>12} {n(r['Delta_full_E2_equals_split'],4):>10}")
    chk = {"E1_ratio_gg1_all": all(r["mix_ratio"] > 10 for r in rows)}
    print(chk)
    res = {"id": "coulomb-isospin-mixing", "delta_mev": n(DELTA, 8), "checks": chk,
           "rows": [{k: (n(v, 12) if k not in ("pair", "A") else v) for k, v in r.items()} for r in rows]}
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(res, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    (_HERE / "isospin-mixing.witness.json").write_text(json.dumps(_payload, indent=1, ensure_ascii=False) + "\n")


main()
