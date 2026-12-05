#!/usr/bin/env python3
"""c_eff(A) at fixed d=3/2 lambda from the FCC site sum. See PREREGISTRATION.md (pushed first). mpmath, proton pin; no nuclear datum."""
from __future__ import annotations
import json, sys
from pathlib import Path
import numpy as np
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
    aq = 1 / P.ALPHA.solve_form_b_alpha_inv(q0)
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
        sel = [A for A in range(11, 60)]
        x = np.array([float(A) ** (1 / 3) for A in sel]); y = np.array([float(R[A]) for A in sel])
        sl, ic = np.polyfit(x, y, 1)
        r2 = 1 - ((y - (sl * x + ic)) ** 2).sum() / ((y - y.mean()) ** 2).sum()
        skins = np.array([float(R[A] - c_fcc * mp.mpf(A) ** (mp.mpf(1) / 3)) for A in sel])
        spread = skins.max() / skins.min() - 1
        c3 = float(R[3] / lam * 0 + R[3] / mp.mpf(3) ** (mp.mpf(1) / 3))
        res = {"c_inf": sl, "delta": ic / sl, "R2": r2, "T1": bool(r2 > 0.999), "T2_cinf_within_3pct": bool(abs(sl / float(c_fcc) - 1) < 0.03),
               "skin_mean": float(skins.mean()), "skin_spread": float(spread),
               "T3": bool(spread < 0.15 and abs(skins.mean() / float(skin_L2) - 1) < 0.25),
               "c_eff": {str(A): mp.nstr(R[A] / mp.mpf(A) ** (mp.mpf(1) / 3), 8) for A in (3, 4, 7, 12, 16, 24, 40, 60)},
               "c_eff_3_over_q0sq": c3 / float(q0 ** 2)}
        out["arms"][arm] = res
        print(arm, {k: (round(v, 4) if isinstance(v, float) else v) for k, v in res.items() if k != "c_eff"})
        print("  c_eff:", res["c_eff"])
    (_HERE / "c-eff.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1, ensure_ascii=False, default=float) + "\n")


main()
