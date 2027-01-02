#!/usr/bin/env python3
"""d*(A): spacing at which the FCC site-pair mean energy equals the corpus ball pair energy. See PREREGISTRATION.md (pushed first).
mpmath, proton pin; no nuclear datum read."""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parents[2] / "computations" / "probes" / "coulomb_lattice_strand_sum"))
import lattice_strand_sum_probe as L  # noqa: E402
P = L.P
mp, CE = P.mp, P.CE


def main():
    q0 = P.q_at(dps=P.WORK_DPS)
    hbar_c = (P.codata("Planck constant").value / (2 * mp.pi) * P.codata("speed of light in vacuum").value
              / (P.codata("elementary charge").value * mp.mpf("1e6"))) * mp.mpf("1e15")
    lam = hbar_c / P.ALPHA.M_PI_CHARGED_MEV
    aq = 1 / P.ALPHA.solve_form_c_alpha_inv(q0)
    res = {}
    for arm, a in (("P", mp.mpf(0)), ("Y", lam / 2)):
        rows = []
        for A in range(3, 61):
            Z = max(2, A // 2)
            e_ball = 2 * mp.mpf(CE.coulomb_energy_mev(Z, A, cell="q0sq")) / (Z * (Z - 1))  # E = e*Z(Z-1)/2 pairs
            cnt = L.pair_distances(A)
            npairs = A * (A - 1) // 2
            f = lambda x: L.S_sum(cnt, x, a, aq, hbar_c) / npairs - e_ball  # noqa: E731
            d = L.solve_decreasing(f, lam / 20, 20 * lam)
            rows.append((A, d / lam))
        res[arm] = rows
    out = {"id": "bond-length-cell-consistency-all-a", "lambda_pi_fm": mp.nstr(lam, 30), "arms": {}}
    chk = {}
    for arm, rows in res.items():
        sel = [(A, d) for A, d in rows if 11 <= A <= 59]
        ds = [d for _, d in sel]
        spread = max(ds) / min(ds) - 1
        # exact least-squares line y = sl*x + ic in mpmath (replaces float64 numpy.polyfit)
        xs = [mp.mpf(A) ** (-mp.mpf(1) / 3) for A, _ in sel]
        nn = len(xs); mx = sum(xs) / nn; my = sum(ds) / nn
        sl = sum((x - mx) * (y - my) for x, y in zip(xs, ds)) / sum((x - mx) ** 2 for x in xs)
        ic = my - sl * mx
        r2 = 1 - sum((y - (sl * x + ic)) ** 2 for x, y in zip(xs, ds)) / sum((y - my) ** 2 for y in ds)
        d3 = dict(rows)[3]
        chk[arm] = {"T1_const_5pct": bool(spread < mp.mpf("0.05")), "T2_linear_R2_gt_0.99": bool(r2 > mp.mpf("0.99")), "T3_d3_matches_1.4746_1pct": bool(abs(d3 / mp.mpf("1.4746") - 1) < mp.mpf("0.01"))}
        print(arm, "d*(3)=%.4f spread(11-59)=%.2f%% slope=%.4f intercept(A->inf)=%.4f R2=%.4f" % (d3, 100 * spread, sl, ic, r2), chk[arm])
        from decimal import Decimal as _Dec
        print("  d*(A):", " ".join("%d:%.3f" % (A, _Dec(mp.nstr(mp.mpf(d), 18))) for A, d in rows if A in (3, 4, 7, 12, 16, 24, 32, 40, 50, 60)))
        out["arms"][arm] = {"d_star_over_lambda": {str(A): mp.nstr(d, 10) for A, d in rows}, "spread_11_59": mp.nstr(spread, 30), "slope": mp.nstr(sl, 30), "intercept": mp.nstr(ic, 30), "R2": mp.nstr(r2, 30)}
    out["checks"] = chk
    (_HERE / "cell-consistency.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=1, ensure_ascii=False) + "\n")


main()
