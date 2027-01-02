"""Closed forms for the reading-3 q-ILP (exact; no enumeration).

Lean: QOU.MassTheory.ReadingThreeChebyshev.probeCheb_eq_cheb proves that the single-strand
reading-3 character of the photon_pair_chain probe (transfer (A,B,C) -> (C, A+XC, B-XC),
X = (q - 1/q)^2) equals the Chebyshev sequence c_0 = 2, c_1 = -s, c_{k+2} = -s c_{k+1} - c_k
with s = q^2 - 1 + q^-2; cheb_period_three_at_one proves period three at q = 1.

Functions (exact rational q, fractions.Fraction or flint fmpq):
  cheb(k, q)                single-strand character, O(k) exact
  single_strand_pass(k, q)  cheb(k, q) >= 0
  passing_ks(q, kmax)       the allowed k (Sturmian set, exactly 3Z only at q = 1)
  z_capped(q, kmax, mmax, exceptions)  product formula for Z over the box, + listed exceptional states
Mathematics only; model units.
"""
from __future__ import annotations
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
from fractions import Fraction


def s_of(q):
    return q * q - 1 + 1 / (q * q)


def cheb(k: int, q):
    s = s_of(q)
    a, b = 2 * (q ** 0), -s
    if k == 0:
        return a
    for _ in range(k - 1):
        a, b = b, -s * b - a
    return b


def single_strand_pass(k: int, q) -> bool:
    return cheb(k, q) >= 0


def passing_ks(q, kmax: int):
    s = s_of(q); out = []; a, b = 2 * (q ** 0), -s
    for k in range(1, kmax + 1):
        if b >= 0: out.append(k)
        a, b = b, -s * b - a
    return out


def qint(x, n: int):
    """Classical (one-sided) q-integer [n]_x = 1 + x + ... + x^{n-1}, the
    bracket in L([n]_x) of QOU.MassTheory.QEhrhart.chapoton_segment."""
    return sum(x ** i for i in range(n))


def segment_L(x, a: int, c: int, X):
    """Chapoton's q-Ehrhart polynomial of the segment [a, a+c] in base x, at the variable X
    (Lean: QOU.MassTheory.QEhrhart.chapoton_segment, L([n]_x) = sum_{j=na}^{n(a+c)} x^j)."""
    y = 1 + (x - 1) * X
    return y ** a * (1 + x * X * sum(y ** i for i in range(c)))


def k_factor(q, n: int):
    """Single-strand k factor for k = 3k', k' in [1, n] (valid while 3 | k is the rule, k <= 22 at q0):
    sum_{k'=1}^n q^-6k' = L_{[0,1]}([n]_x) - 1 with x = q^-6 (Chapoton segment case)."""
    x = q ** -6
    return segment_L(x, 0, 1, qint(x, n)) - 1


def z_capped(q, kmax: int, mmax: int, exceptions=()):
    """Z = (sum_{k allowed, k<=kmax} q^-2k)^3 * sum_{m0 m1 even, m<=mmax} q^-4(m0+m1) + sum_exc q^-cost.
    Valid where the joint reading-3 constraint factorises (verified for kmax <= 12, mmax <= 4 with the
    two exceptions (12,12,9,1,1), (12,12,12,1,1))."""
    K = sum(q ** (-2 * k) for k in passing_ks(q, kmax))
    M = sum(q ** (-4 * (a + b)) for a in range(1, mmax + 1) for b in range(1, mmax + 1) if (a * b) % 2 == 0)
    E = sum(q ** -(2 * sum(e[:3]) + 4 * sum(e[3:])) for e in exceptions)
    return K ** 3 * M + E


if __name__ == "__main__":
    import json, sys
    from pathlib import Path
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    q0 = Fraction(1109978582751380808, 10 ** 18)
    out = {}
    # cross-check 1: closed form vs the probe's transfer for k <= 40, symbolically exact at q0
    import photon_pair_chain_hadic_probe as B
    from flint import fmpz_poly, fmpq
    X = B.L(fmpz_poly([1, 0, -2, 0, 1]), 2); ONE, ZERO = B.ONE, B.ZERO
    A, Bc, C = ONE, ZERO, ZERO; Q0f = fmpq(q0.numerator, q0.denominator); agree = True
    for k in range(1, 41):
        A, Bc, C = C, A + X * C, Bc - X * C
        t = (2 * A + Bc * (-(ONE + X)) + C * ((ONE + X) * (ONE + X) - 2)).ev(Q0f)
        agree &= (Fraction(int(t.p), int(t.q)) == cheb(k, q0))
    out["transfer_equals_chebyshev_k_le_40_at_q0"] = agree
    out["passing_k_q0_upto_100"] = passing_ks(q0, 100)
    out["passing_k_q1_upto_30"] = passing_ks(Fraction(1), 30)
    # cross-check 2: product formula vs enumerated Z (k<=12, m<=4)
    w = json.loads((Path(__file__).parent / "q_ilp_ehrhart_extend_k12_m4.witness.json").read_text())
    cost = lambda s: 2 * sum(s[:3]) + 4 * sum(s[3:])
    Zenum = sum(q0 ** -cost(s) for s in w["feasible"])
    exc = [s for s in w["feasible"] if (s[3] * s[4]) % 2 == 1]
    out["z_product_formula_equals_enumeration_k12_m4"] = (z_capped(q0, 12, 4, exc) == Zenum)
    out["exceptions"] = exc
    out["chapoton_k_factor_equals_direct_sum_n_le_7"] = all(
        k_factor(q0, n) == sum(q0 ** (-6 * j) for j in range(1, n + 1)) for n in range(1, 8))
    out["q0Anchor"] = "proton"
    out["q0AnchorReason"] = "evaluates at q0 = 1.109978582751380808, the proton pin to 18 digits"
    print(json.dumps(out, indent=1))
    (Path(__file__).parent / "reading3_closed_form.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine=None, q0_anchor="proton"), indent=1) + "\n")
