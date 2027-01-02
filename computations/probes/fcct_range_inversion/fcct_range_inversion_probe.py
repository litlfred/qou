#!/usr/bin/env python3
"""Range inversion of the strand-pair fold (bean qou-fcct). See PREREGISTRATION.md. mpmath only."""
from __future__ import annotations
import json, sys
from pathlib import Path
from qou_substrate.witness import q0_stamped
_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent / "surface_width_from_strands"))
import surface_width_probe as W  # noqa: E402
P = W.P
mp = W.mp


def main() -> int:
    q0 = P.q_at(dps=P.WORK_DPS)
    two, three, four = (mp.mpf(k) for k in (2, 3, 4))
    cfcc = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * three / two
    ceff = lambda A, a: mp.mpf(3) / 5 / (W.selfenergy_ball_yukawa(cfcc * mp.cbrt(A), a) * mp.cbrt(A))  # noqa: E731
    tgt = q0 ** 2
    lo, hi = mp.mpf("0.3"), mp.mpf(1)
    f = lambda a: ceff(3, a) - tgt  # noqa: E731
    assert f(lo) < 0 < f(hi)
    for _ in range(200):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if f(mid) < 0 else (lo, mid)
    a_star = (lo + hi) / 2
    menu = {"m1_1/2": mp.mpf(1) / 2, "m2_1/(1+q0)": 1 / (1 + q0), "m3_1/(2q0)": 1 / (2 * q0),
            "m4_1/(1+q0^2)": 1 / (1 + q0 ** 2), "m5_q0/(1+q0^2)": q0 / (1 + q0 ** 2)}
    tol = mp.mpf("0.003")
    rows, exp_hits = {}, mp.mpf(0)
    span = mp.mpf("0.55") - mp.mpf("0.40")
    for n, m in menu.items():
        rows[n] = {"value": mp.nstr(m, 12), "a_star_over_m_minus_1": mp.nstr(a_star / m - 1, 8),
                   "hit": bool(abs(a_star / m - 1) < tol)}
        exp_hits += 2 * tol * m / span
    errs = []
    from_pairs = []
    for nm, z1, z2, A in P.MIR.PAIRS:
        split = P.MIR.split_ame(z1, z2, A)
        d1 = mp.mpf(P.CE.mirror_displacement_mev(z2, z1, A, cell="one"))
        errs.append(d1 / ceff(A, a_star) / split - 1)
    med = W.med(errs)
    out = {"id": "fcct-range-inversion", "prereg": "PREREGISTRATION.md", "q0": mp.nstr(q0, 30),
           "a_star": mp.nstr(a_star, 15), "a_star_over_half_minus_1": mp.nstr(2 * a_star - 1, 8),
           "menu": rows, "expected_hits_under_null": mp.nstr(exp_hits, 6),
           "mirror_median_abs_at_a_star": mp.nstr(med, 8),
           "checks": {"R0_within_2pct_of_half": bool(abs(2 * a_star - 1) < mp.mpf("0.02")),
                      "R1_no_menu_hit": not any(r["hit"] for r in rows.values()),
                      "R2_median_le_3p09pct": bool(med <= mp.mpf("0.0309"))}}
    print(json.dumps(out, indent=1))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped(out, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
    (_HERE / "fcct-range-inversion.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
