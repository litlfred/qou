#!/usr/bin/env python3
"""Beta-decay conjecture tests (thread "Test the beta decay conjectures", 2026-12-04).

Evaluates, at symbolic q and at the proton-pinned q0, the algebraic quantities behind the
Lean audit QOU/Nuclear/BetaDecayConjectureAudit.lean. Nothing here is a proof input; measured
values are not used at all (no comparison column), so no choice is made by miss.

1. Electroweak fixed-point cubic  hbar^2 H a^3 - H a^2 + T a - 1 : uniqueness margin
   3 hbar^2 T - H (> 0 => unique real root, Lean `ew_fixed_point_unique`), the threshold
   q* below which the margin fails, and the root count at q -> 1.
2. g_A^(0)(q) = (5/3)(1 - [2]^-2) and the Cabibbo Cayley weights; classical limits.
"""
import json
import sys
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default

set_compute_dps(50)
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
try:
    from q_parameter import q_at  # proton pin
    Q0 = mp.mpf(str(q_at(50)))
except Exception:  # pragma: no cover - fallback to the recorded 50-digit pin
    from qou_substrate.constants import Q_50_DIGIT_STR
    Q0 = mp.mpf(Q_50_DIGIT_STR)

PI = mp.pi  # the period symbol p, read as pi only at evaluation


def qint(q, n):
    return (q**n - q**-n) / (q - 1 / q)


def ew(q):
    T = q * qint(q, 2) / 2 * qint(q, 4) * qint(q, 6) * qint(q, 8) + 1 / PI
    H = qint(q, 2) / (8 * PI)
    hb = 1 - 1 / q
    return T, H, hb


def margin(q):
    T, H, hb = ew(q)
    return 3 * hb**2 * T - H


def real_pos_roots(q):
    T, H, hb = ew(q)
    rs = mp.polyroots([hb**2 * H, -H, T, -1], maxsteps=400, extraprec=80)
    return [mp.re(r) for r in rs if abs(mp.im(r)) < mp.mpf(10) ** -30 and mp.re(r) > 0]


def main():
    out = {}
    T, H, hb = ew(Q0)
    roots = real_pos_roots(Q0)
    qstar = mp.findroot(margin, mp.mpf("1.01"))
    out["ew"] = {
        "q0": mp.nstr(Q0, 20),
        "T_EW": mp.nstr(T, 20), "H": mp.nstr(H, 20), "hbar_q": mp.nstr(hb, 20),
        "uniqueness_margin_3hbar2T_minus_H": mp.nstr(margin(Q0), 20),
        "positive_real_roots": [mp.nstr(r, 25) for r in roots],
        "q_star_margin_zero": mp.nstr(qstar, 20),
        "classical_q1_quadratic_roots": [mp.nstr(x, 15) for x in mp.polyroots([-ew(mp.mpf(1) + mp.mpf(10)**-20)[1], ew(mp.mpf(1) + mp.mpf(10)**-20)[0], -1])],
        "positive_real_roots_just_above_q_star": [mp.nstr(r, 15) for r in real_pos_roots(qstar * (1 - mp.mpf(10)**-4))],
    }
    b2 = qint(Q0, 2)
    h = Q0 - 1 / Q0
    out["weak"] = {
        "gA0_q0": mp.nstr(mp.mpf(5) / 3 * (1 - 1 / b2**2), 20),
        "gA0_q1": "5/4",
        "Vud2_q0": mp.nstr(b2**2 / (b2**2 + 4 * h**2), 20),
        "Vus_q0": mp.nstr(mp.sqrt(4 * h**2 / (b2**2 + 4 * h**2)), 20),
        "tan_thetaC_q0 = 2h/[2] = 2 tanh(ln q)": mp.nstr(2 * h / b2, 20),
    }
    print(json.dumps(out, indent=2, default=_mpf_json_default))
    (HERE / "beta-decay-conjecture-tests.witness.json").write_text(json.dumps(
        {"computation": "beta-decay-conjecture-tests", "engine": "mpmath", "dps": 50,
         "q0Anchor": "proton", "data": out,
         "caveats": ["no measured values used; evaluation only, not a proof input"]}, indent=2, default=_mpf_json_default) + "\n")


if __name__ == "__main__":
    main()
