"""q0pl: Form C alpha at the one-term and two-term proton pins (see PREREGISTRATION.md)."""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "probes"))
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))

import mpmath as mp  # noqa: E402
import alpha_em_two_term_q0_pull_probe as P  # noqa: E402  (sets dps 70)
from per_observable_100x_status import _alpha_em_inv_form_c_at as ainv_C  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402


def main() -> int:
    set_compute_dps(70)
    q_ref = mp.mpf(P.Q_50_DIGIT_STR)
    q1 = P.solve(P.mp_one_term, P.MP_ME, q_ref)
    q2 = P.solve(P.mp_two_term, P.MP_ME, q1)
    r1 = P.ppb(ainv_C(q1), P.AINV)
    r2 = P.ppb(ainv_C(q2), P.AINV)
    slope = q2 * mp.diff(ainv_C, q2) / ainv_C(q2)
    lin = slope * mp.log(q2 / q1) * P.PPB
    print(f"q2 vs q1: {P.s((q2 / q1 - 1) * P.PPB, 10)} ppb")
    print(f"Form C 1/alpha at q1: {P.s(ainv_C(q1), 16)}  resid {P.s(r1, 8)} ppb")
    print(f"Form C 1/alpha at q2: {P.s(ainv_C(q2), 16)}  resid {P.s(r2, 8)} ppb")
    print(f"slope d ln(1/a)/d ln q at q2: {P.s(slope, 10)}")
    print(f"F1 linear account {P.s(lin, 8)} vs exact shift {P.s(r2 - r1, 8)}: "
          f"{'HELD' if abs(lin - (r2 - r1)) < mp.mpf('0.05') else 'FAILED'}")
    print(f"F2 residual at q2 in [+60, +90] ppb: {'HELD' if 60 <= r2 <= 90 else 'FAILED'}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
