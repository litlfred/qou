#!/usr/bin/env python3
"""c_eff(A) at fixed d=3/2 lambda from the FCC site sum. See PREREGISTRATION.md (pushed first). mpmath, proton pin; no nuclear datum."""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parents[0] / "coulomb_lattice_strand_sum"))
import lattice_strand_sum_probe as L  # noqa: E402
P = L.P
mp = P.mp


def main():
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)
    c_fcc = (3 / (4 * mp.pi * mp.sqrt(2))) ** (mp.mpf(1) / 3) * mp.mpf(3) / 2
    skin_L2 = q0 ** 2 - c_fcc
    d = mp.mpf(3) / 2 * lam
    out = {"id": "bond-length-c-eff-fixed-d", "c_fcc": mp.nstr(c_fcc, 12), "skin_L2": mp.nstr(skin_L2, 12), "q0sq": mp.nstr(q0 ** 2, 12), "arms": {}}
    for arm, a in (("P", mp.mpf(0)), ("Y", lam / 2)):
        R = {}
        for A in range(3, 61):
            cnt = L.pair_distances(A)
            e = L.S_sum(cnt, d, a, aq, hbar_c) / (A * (A - 1) // 2)
            R[A] = mp.mpf(6) / 5 * aq * hbar_c / e / lam
        sel = list(range(11, 60))
        n = len(sel)
        xs = [mp.mpf(A) ** (mp.mpf(1) / 3) for A in sel]; ys = [R[A] for A in sel]
        mx, my = mp.fsum(xs) / n, mp.fsum(ys) / n
        sxx = mp.fsum((x - mx) ** 2 for x in xs); sxy = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys))
        sl = sxy / sxx; ic = my - sl * mx
        ss_res = mp.fsum((y - (sl * x + ic)) ** 2 for x, y in zip(xs, ys)); ss_tot = mp.fsum((y - my) ** 2 for y in ys)
        r2 = 1 - ss_res / ss_tot
        skins = [R[A] - c_fcc * mp.mpf(A) ** (mp.mpf(1) / 3) for A in sel]
        spread = max(skins) / min(skins) - 1
        skin_mean = mp.fsum(skins) / n
        c3 = R[3] / mp.mpf(3) ** (mp.mpf(1) / 3)
        res = {"c_inf": mp.nstr(sl, 12), "delta": mp.nstr(ic / sl, 12), "R2": mp.nstr(r2, 12), "T1": bool(r2 > mp.mpf("0.999")),
               "T2_cinf_within_3pct": bool(abs(sl / c_fcc - 1) < mp.mpf("0.03")),
               "skin_mean": mp.nstr(skin_mean, 12), "skin_spread": mp.nstr(spread, 12),
               "T3": bool(spread < mp.mpf("0.15") and abs(skin_mean / skin_L2 - 1) < mp.mpf("0.25")),
               "c_eff": {str(A): mp.nstr(R[A] / mp.mpf(A) ** (mp.mpf(1) / 3), 8) for A in (3, 4, 7, 12, 16, 24, 40, 60)},
               "c_eff_3_over_q0sq": mp.nstr(c3 / q0 ** 2, 12)}
        out["arms"][arm] = res
        print(arm, {k: v for k, v in res.items() if k != "c_eff"})
        print("  c_eff:", res["c_eff"])
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    (_HERE / "c-eff.witness.json").write_text(json.dumps(_payload, indent=1, ensure_ascii=False) + "\n")


main()
