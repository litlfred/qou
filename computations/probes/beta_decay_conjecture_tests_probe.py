#!/usr/bin/env python3
"""Beta-decay conjecture tests (thread "Test the beta decay conjectures", 2026-12-04).

Evaluates, at symbolic q and at the proton-pinned q0, the algebraic quantities behind the
Lean audit QOU/Nuclear/BetaDecayConjectureAudit.lean. Nothing here is a proof input; measured
values are not used at all (no comparison column), so no choice is made by miss.

1. Electroweak fixed-point cubic  hbar^2 H a^3 - H a^2 + T a - 1 : uniqueness margin
   3 hbar^2 T - H (> 0 => unique real root), the threshold q* below which the margin fails,
   and the root count at q -> 1. This is the sigma = -1 cubic. Since the owner ruling of
   2026-12-19 (sigma = +1) the Lean statement is `ew_fixed_point_unique_in_window`: the
   sigma = +1 cubic has a second positive root, so uniqueness holds only on [0, 2/T]
   (docs/audits/2026-12-19-vev-loop-sign-plus.md). This probe is kept as the sigma = -1 record.
2. g_A^(0)(q) = (5/3)(1 - [2]^-2) and the Cabibbo Cayley weights; classical limits.
"""
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default, WitnessBuilder as _WB

set_compute_dps(50)
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
from exact_algebraic import certified_real_root  # certified cut of a real root (qou-sdx8)
try:
    from q_parameter import q_at  # proton pin
    Q0 = q_at(50)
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


def cubic_real_roots(c3, c2, c1, c0):
    """Real roots of c3 x^3 + c2 x^2 + c1 x + c0 in closed form (Cardano / trigonometric)."""
    a, b, c = c2 / c3, c1 / c3, c0 / c3
    p = b - a * a / 3
    r = 2 * a ** 3 / 27 - a * b / 3 + c          # depressed cubic t^3 + p t + r, x = t - a/3
    disc = -(4 * p ** 3 + 27 * r ** 2)           # > 0: three real roots
    if disc > 0:
        m = 2 * mp.sqrt(-p / 3)
        th = mp.acos(3 * r / (p * m)) / 3
        return [m * mp.cos(th - 2 * mp.pi * k / 3) - a / 3 for k in range(3)]
    s = mp.sqrt(r * r / 4 + p ** 3 / 27)
    rc = lambda x: mp.sign(x) * mp.cbrt(abs(x))  # real cube root  # noqa: E731
    return [rc(-r / 2 + s) + rc(-r / 2 - s) - a / 3]


def quad_roots(a, b, c):
    """The two roots of a x^2 + b x + c (closed form, real discriminant), ascending as polyroots gave them."""
    d = mp.sqrt(b * b - 4 * a * c)
    return sorted([(-b - d) / (2 * a), (-b + d) / (2 * a)])


def real_pos_roots(q):
    T, H, hb = ew(q)
    return [r for r in cubic_real_roots(hb**2 * H, -H, T, -1) if r > 0]


def margin_zero_cut(lo, hi):
    """The root of margin(q) = 3 hbar^2 T - H in [lo, hi] as a certified cut.

    Clearing denominators, margin(q) = N(q)/(8 pi q^17 (q^2-1)^4) with N an integer polynomial in q and
    pi (degree 42); its coefficients are evaluated at the working precision and the root is an exact
    cut (exact_algebraic.certified_real_root: sign change and monotonicity certified in interval
    arithmetic). The bracket is narrowed by plain sign tests until the certificate closes."""
    qs, ps = sp.symbols("q p", positive=True)
    qi_ = lambda n: (qs**n - qs**-n) / (qs - 1 / qs)  # noqa: E731
    T_ = qs * qi_(2) / 2 * qi_(4) * qi_(6) * qi_(8) + 1 / ps
    H_ = qi_(2) / (8 * ps)
    num, _ = sp.fraction(sp.together(sp.simplify(3 * (1 - 1 / qs) ** 2 * T_ - H_)))
    cs = sp.Poly(sp.expand(num), qs).all_coeffs()

    def co(c):
        pc = sp.Poly(c, ps)
        a_, b_ = sp.Rational(pc.coeff_monomial(ps)), sp.Rational(pc.coeff_monomial(1))
        return mp.mpf(a_.p) / a_.q * mp.pi + mp.mpf(b_.p) / b_.q

    mc = [co(c) for c in cs]
    lo, hi = mp.mpf(lo), mp.mpf(hi)
    for _ in range(80):
        try:
            return certified_real_root(mc, lo, hi, dps=mp.mp.dps + 10)
        except ValueError:
            mid = (lo + hi) / 2
            if mp.polyval(mc, lo) * mp.polyval(mc, mid) <= 0:
                hi = mid
            else:
                lo = mid
    raise ValueError("no certified bracket for the margin root")


def main():
    out = {}
    T, H, hb = ew(Q0)
    roots = real_pos_roots(Q0)
    qstar = margin_zero_cut(mp.mpf("1.0117"), mp.mpf("1.0119"))  # margin changes sign once here
    out["ew"] = {
        "q0": mp.nstr(Q0, 20),
        "T_EW": mp.nstr(T, 20), "H": mp.nstr(H, 20), "hbar_q": mp.nstr(hb, 20),
        "uniqueness_margin_3hbar2T_minus_H": mp.nstr(margin(Q0), 20),
        "positive_real_roots": [mp.nstr(r, 25) for r in roots],
        "q_star_margin_zero": mp.nstr(qstar, 20),
        "classical_q1_quadratic_roots": [mp.nstr(x, 15) for x in quad_roots(-ew(mp.mpf(1) + mp.mpf(10)**-20)[1], ew(mp.mpf(1) + mp.mpf(10)**-20)[0], -1)],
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
        _WB.stamp_staleness_metadata({"computation": "beta-decay-conjecture-tests", "engine": "mpmath", "dps": 50,
         "q0Anchor": "proton", "data": out,
         "caveats": ["no measured values used; evaluation only, not a proof input"]}, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=2, default=_mpf_json_default) + "\n")


if __name__ == "__main__":
    main()
