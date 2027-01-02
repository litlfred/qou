#!/usr/bin/env python3
"""d*(A) under three placements. See PREREGISTRATION.md (pushed first). mpmath, proton pin; no nuclear datum read."""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(str(x)), 18))

import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402
_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[2]
sys.path.insert(0, str(_ROOT / "computations" / "probes" / "coulomb_lattice_strand_sum"))
sys.path.insert(0, str(_ROOT / "computations"))
import lattice_strand_sum_probe as L  # noqa: E402
import tetrahedral_3d_simplicial_binding as T  # noqa: E402
P = L.P
mp, CE = P.mp, P.CE


def dist_counts(pts):
    cnt = {}
    n = len(pts)
    for i in range(n):
        for j in range(i + 1, n):
            s = sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3))
            cnt[s] = cnt.get(s, 0) + 1
    return cnt


def main():
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)
    full = {"O": L.fcc_ball(60), "R": T.build_fcc_shell_ordering(60, layers=False), "F": T.build_fcc_shell_ordering(60, layers=True)}
    out = {"id": "bond-length-placement-all-a", "d_star_over_lambda": {}, "spread_11_59": {}, "checks": {}}
    for pl, pts_all in full.items():
        for arm, a in (("P", mp.mpf(0)), ("Y", lam / 2)):
            ds = {}
            for A in range(3, 61):
                Z = max(2, A // 2)
                e_ball = 2 * mp.mpf(CE.coulomb_energy_mev(Z, A, cell="q0sq")) / (Z * (Z - 1))
                cnt = dist_counts(pts_all[:A])
                npairs = A * (A - 1) // 2
                ds[A] = L.solve_decreasing(lambda x: L.S_sum(cnt, x, a, aq, hbar_c) / npairs - e_ball, lam / 20, 20 * lam) / lam
            sel = [ds[A] for A in range(11, 60)]
            sp = max(sel) / min(sel) - 1
            key = pl + arm
            out["d_star_over_lambda"][key] = {str(A): mp.nstr(v, 8) for A, v in ds.items()}
            out["spread_11_59"][key] = mp.nstr(sp, 30)
            out["checks"][key] = {"T1_spread_lt_5pct": bool(sp < mp.mpf("0.05"))}
            print(key, "spread %.1f%%" % (100 * sp), " ".join("%d:%.3f" % (A, _df(ds[A])) for A in (3, 4, 7, 12, 16, 24, 32, 40, 50, 60)))
    (_HERE / "placement.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=1, ensure_ascii=False) + "\n")


main()
