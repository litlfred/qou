"""Option C: scale-free Hahn-Exton zero ratio j2/j1 vs the rho radial ratio.

Preregistered in PREREGISTRATION.md (written before this file). Scored once.
J_nu(x; Q) = x^nu (Q^{nu+1};Q)_inf/(Q;Q)_inf * 1phi1(0; Q^{nu+1}; Q, Q x^2).
The prefactor is positive for x > 0, so zeros are those of the 1phi1 series.
Exact, certified (owner 2026-12-18 "Exact where possible, hold rest"): q0 is the certified pin
taken as the exact rational of its binary mantissa, so Q, x, z are exact rationals and b is
exact except for the surd q0^(-3/2), which is cut between two rationals. The sign of 1phi1 at a
rational x is PROVED by outward-rounded rational interval sums plus a geometric tail bound.
Zeros are bracketed by a proved sign change on the grid and bisected on exact rationals; each
reported zero is the midpoint of a certified bracket of width <= 1e-40. No float64, no working
precision setting; mpmath only prints. Nothing is wired.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
def isqrt(n: int) -> int:
    if n <= 0:
        return 0
    x = 1 << ((n.bit_length() + 1) >> 1)
    while True:
        y = (x + n // x) >> 1
        if y >= x:
            return x
        x = y
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in (ROOT / "tools" / "qou-substrate" / "python", ROOT / "computations", ROOT / "computations" / "substrate"):
    sys.path.insert(0, str(p))
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, WitnessBuilder as _WB  # mpf-safe json default (qou-rlqb)

set_compute_dps()  # display-only mpf below, but keep the module off the dps=15 default

P = 640                 # interval endpoints are integers / 2^P, rounded OUTWARD (proved bounds)
ONE = 1 << P
BRACKET = Fraction(1, 10 ** 40)
R_RHO = Fraction(1465) / Fraction("775.26")
SIG_RHO = Fraction("0.032")


def nstr(x, k):
    """Print only: k significant digits of the exact rational x (sp.N at 60 digits)."""
    return mp.nstr(mp.mpf(str(sp.N(sp.Rational(x.numerator, x.denominator), 60)), prec=230), k)


def cut(fr):
    """[lo, hi] * 2^-P with lo <= fr <= hi, fr > 0 an exact rational."""
    n, d = fr.numerator << P, fr.denominator
    return n // d, -(-n // d)


def cut_sqrt(fr):
    """[lo, hi] * 2^-P around sqrt(fr): a certified rational cut of the surd."""
    n, d = fr.numerator << (2 * P), fr.denominator
    lo = isqrt(n // d)
    return lo, lo + 1


def mul(a, b):
    return (a[0] * b[0]) >> P, -((-(a[1] * b[1])) >> P)


def div(a, b):
    return (a[0] << P) // b[1], -((-(a[1] << P)) // b[0])


def one_minus(a):
    return ONE - a[1], ONE - a[0]


def phi11_sign(b, Q, x):
    """Proved sign of 1phi1(0; b; Q, Q x^2) at the exact rational x (0 < b, Q < 1).

    Terms t_k = (-1)^k Q^{k(k-1)/2} z^k / ((b;Q)_k (Q;Q)_k); |t_{k+1}/t_k| = r_k =
    Q^k z/((1-bQ^k)(1-Q^{k+1})) strictly decreases in k, so once r_k <= 1/2 the tail after
    t_k is at most |t_k| r_k/(1-r_k) <= |t_k|. The partial sum is an outward-rounded interval.
    """
    z = cut(Q * x * x)
    Qc = cut(Q)
    mag = (ONE, ONE)
    s_lo = s_hi = ONE
    Qk1, Qk = (ONE, ONE), Qc            # Q^(k-1), Q^k at k = 1
    for k in range(1, 2000):
        mag = mul(mag, div(mul(Qk1, z), mul(one_minus(mul(b, Qk1)), one_minus(Qk))))
        if k % 2:
            s_lo, s_hi = s_lo - mag[1], s_hi - mag[0]
        else:
            s_lo, s_hi = s_lo + mag[0], s_hi + mag[1]
        Qk1, Qk = Qk, mul(Qk, Qc)
        r = div(mul(Qk1, z), mul(one_minus(mul(b, Qk1)), one_minus(Qk)))
        if 2 * r[1] <= ONE:
            if s_lo - mag[1] > 0:
                return 1
            if s_hi + mag[1] < 0:
                return -1
    raise ArithmeticError(f"sign of 1phi1 not certified at x = {x}")


def zeros(b, Q, nzeros, x_max, steps):
    """Certified brackets [lo, hi] (hi - lo <= 1e-40) of the first sign changes on the grid."""
    out = []
    xs = [Fraction(x_max) * i / steps for i in range(1, steps + 1)]
    prev_x, prev_f = xs[0], phi11_sign(b, Q, xs[0])
    for x in xs[1:]:
        fx = phi11_sign(b, Q, x)
        if fx != prev_f:
            lo, hi, flo = prev_x, x, prev_f
            while hi - lo > BRACKET:
                mid = (lo + hi) / 2
                if phi11_sign(b, Q, mid) == flo:
                    lo = mid
                else:
                    hi = mid
            out.append((lo, hi))
            if len(out) >= nzeros:
                return out
        prev_x, prev_f = x, fx
    return out


def base(q0, a, nu):
    """Q = q0^-a (exact) and b = Q^(nu+1) = q0^(-a(nu+1)) (exact, or a certified surd cut)."""
    Q = 1 / q0 ** a
    e = a * (nu + 1)
    if e.denominator == 1:
        return Q, cut(1 / q0 ** int(e))
    assert e.denominator == 2
    return Q, cut_sqrt(1 / q0 ** int(2 * e))


def ratios(q0, a, nu, nz=6, x_max=60, steps=6000):
    Q, b = base(q0, a, nu)
    br = zeros(b, Q, nz, x_max, steps)
    z = [(lo + hi) / 2 for lo, hi in br]
    return Q, br, z, [z[i + 1] / z[i] for i in range(len(z) - 1)]


def main():
    q0m = q_at(120)
    q0 = Fraction(q0m.man) * Fraction(2) ** q0m.exp     # the certified pin, exactly
    nu = Fraction(1, 2)
    Q, br, z, r = ratios(q0, 2, nu)
    width = max(hi - lo for lo, hi in br)
    j21 = r[0]
    miss = abs(j21 - R_RHO)
    null_miss = abs(2 - R_RHO)
    out = {
        "Q": nstr(Q, 30), "nu": "1/2", "q0_pin": "proton (q_at)",
        "zeros": [nstr(x, 30) for x in z],
        "ratios": [nstr(x, 20) for x in r],
        "j2_over_j1": nstr(j21, 20),
        "Q_pow_minus_half": nstr(q0, 20),                # Q^(-1/2) = q0 exactly
        "r_rho": nstr(R_RHO, 12), "sigma_rho": nstr(SIG_RHO, 3),
        "miss": nstr(miss, 12), "null_bessel_miss": nstr(null_miss, 12),
        "certified_bracket_max_width": nstr(width, 5),
        "zero_brackets": [[nstr(lo, 45), nstr(hi, 45)] for lo, hi in br],
    }
    z4 = {}
    for lab, nu4, a4 in (("nu_3_2_Q_q0m2", Fraction(3, 2), 2), ("nu_1_2_Q_q0m1", nu, 1)):
        _, _, zz, rr = ratios(q0, a4, nu4, nz=3)
        z4[lab] = {"zeros": [nstr(x, 20) for x in zz], "j2_over_j1": nstr(rr[0], 20)}
    out["Z4_reported_not_judged"] = z4
    checks = {
        "Z1_within_2sigma": bool(miss <= 2 * SIG_RHO),
        "Z2_beats_bessel_null": bool(miss < null_miss),
        "precision_ok": bool(width < Fraction(1, 10 ** 30)),
    }
    out["checks"] = checks
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
    (HERE / "hahn-exton-zero-ratio.witness.json").write_text(json.dumps(
        _WB.stamp_staleness_metadata({"id": "hahn-exton-zero-ratio", "prereg": "PREREGISTRATION.md", "q0Anchor": "proton",
         "q0Value": nstr(q0, 50), "mpmath": mp.__version__, "data": out}, script_path=__file__, engine="mpmath", q0_anchor="proton"), indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
