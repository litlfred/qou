#!/usr/bin/env python3
"""Full shell-construction Q-value algorithm (rem:shell-construction-rules) at q0.

Q(Z, N) = |R_bare + Delta_shell + log_q W| * hbar_q * m_e / 3, with
  R_bare      = log_q(P_dau / P_par), the bare monotone transfer-matrix chain at
                the canonical Markov parameter z = q^3/(q^2+1) (same routine as
                master_atlas_jacobian_80dps._tm_log_abs_skein, Table A.3);
  Delta_shell = sum over proton and neutron outer shells of
                log_q tau(n_dau) - log_q tau(n_par), tau(n) = tr_M(sigma^n) in H_2(q)
                with tr(1) = 1, tr(sigma) = z; a magic count uses its closing shell size;
  W           = tr_M((sigma_1 sigma_2)^5) in H_3(q), the T_{3,5} weak vertex
                (Lean QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm); about 1.1875 at q0.
The measured Q-values (AME2020) are read from Table A.3 for the comparison only;
nothing is fitted.  Writes shell-algorithm-qvalue.witness.json next to this file.
"""
from __future__ import annotations

import json
from fractions import Fraction
from pathlib import Path

from flint import arb, ctx, fmpq, fmpq_poly
from mpmath import mpf, nstr, workdps
from qou_substrate.constants import M_E_MEV_STR
from qou_substrate.exact import q0_ball
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

# Exact arithmetic (strangler nonexact-compute, milestone qou-sdx0).  q0 is the proton pin
# (owner card 2026-12-26 21:07Z, "Move to proton"; it was the muon pin
# q = 1/(1 - sqrt(Vol(4_1)/(m_mu/m_e))) until then), held as a closed-form cut: the
# certified Arb ball of qou_substrate.exact.q0_ball, read as the rational interval
# [mid - rad, mid + rad] (Arb's radius is a proved bound).  Every trace and skein product
# below is an exact polynomial in h = q - 1/q (fmpq_poly) or an exact rational function of
# q, enclosed on that ball by Arb ball arithmetic; the only transcendental step, log of a
# positive number, is a closed-form cut (a rational interval with a proved remainder,
# `log_cut`).  Cuts are narrowed to width < 2^-180, far below the 6 to 8 printed digits;
# mpmath only prints.  (2026-12-26: replaces a local 50-dps cut, a 16-digit q0 literal and
# the CODATA-2018 m_e literal 0.51099895000.)
M_E_MEV = Fraction(M_E_MEV_STR)  # CODATA 2022
PREC = 768  # working bits of the q0 ball and of the Arb enclosures below
MAGIC = [0, 2, 8, 20, 28, 50, 82, 126]
AME_Q_MEV = {  # Table A.3 (tbl:master-atlas-decays), AME2020 column
    3: "0.01859202", 14: "0.1564765", 60: "2.8228058",
    90: "0.5459674", 137: "1.1756285", 210: "1.1611549",
}
NUCLEI = [(3, 1), (14, 6), (60, 27), (90, 38), (137, 55), (210, 83)]
BITS = 200  # dyadic rounding of the log argument; error 2^-199 per log, recorded in the cut


class Cut:
    """A real number known to lie in the closed rational interval [lo, hi]."""

    def __init__(self, lo: Fraction, hi: Fraction):
        assert lo <= hi
        self.lo, self.hi = lo, hi

    @staticmethod
    def exact(x) -> "Cut":
        x = Fraction(x)
        return Cut(x, x)

    def __add__(self, o: "Cut") -> "Cut":
        return Cut(self.lo + o.lo, self.hi + o.hi)

    def __sub__(self, o: "Cut") -> "Cut":
        return Cut(self.lo - o.hi, self.hi - o.lo)

    def __mul__(self, o: "Cut") -> "Cut":
        ps = [a * b for a in (self.lo, self.hi) for b in (o.lo, o.hi)]
        return Cut(min(ps), max(ps))

    def __truediv__(self, o: "Cut") -> "Cut":
        assert o.lo > 0 or o.hi < 0, "divisor cut contains 0"
        return self * Cut(1 / o.hi, 1 / o.lo)

    def __abs__(self) -> "Cut":
        if self.lo >= 0:
            return self
        if self.hi <= 0:
            return Cut(-self.hi, -self.lo)
        return Cut(Fraction(0), max(-self.lo, self.hi))

    @staticmethod
    def of_ball(b: arb) -> "Cut":
        """The rational interval [mid - rad, mid + rad] of an Arb ball (both are binary
        rationals, read without loss)."""
        def frac(x: arb) -> Fraction:
            man, exp = x.man_exp()
            return Fraction(int(man)) * Fraction(2) ** int(exp)
        m, r = frac(b.mid()), frac(b.rad())
        return Cut(m - r, m + r)

    def log(self) -> "Cut":
        """log is increasing, so log [lo, hi] lies in [log_cut(lo).lo, log_cut(hi).hi]."""
        assert self.lo > 0, "log of a cut that is not positive"
        return Cut(log_cut(self.lo).lo, log_cut(self.hi).hi)

    def show(self, n: int) -> str:
        """n significant digits; the cut must be far narrower than the last digit."""
        mid = (self.lo + self.hi) / 2
        assert self.hi - self.lo <= abs(mid) * Fraction(1, 10 ** (n + 20)), "cut too wide"
        with workdps(n + 20):
            return nstr(mpf(mid.numerator) / mid.denominator, n)


def _atanh_cut(u: Fraction) -> Cut:
    """atanh(u) for |u| <= 1/3: the odd series to |u|^(2J+1) < 2^-(BITS+8), with the tail
    bounded by |u|^(2J+3) / ((2J+3)(1 - u^2))."""
    assert abs(u) <= Fraction(1, 3)
    s, k, pw, u2 = Fraction(0), 0, u, u * u
    while abs(pw) >= Fraction(1, 2 ** (BITS + 8)):
        s += pw / (2 * k + 1)
        pw *= u2
        k += 1
    tail = abs(pw) / ((2 * k + 1) * (1 - u2))
    return Cut(s - tail, s + tail)


LOG2 = Cut.exact(2) * _atanh_cut(Fraction(1, 3))


def log_cut(x: Fraction) -> Cut:
    """log x for a rational x > 0: x = 2^k y with 1/2 < y < 2, y rounded down to a dyadic
    y' = floor(y 2^BITS) / 2^BITS (so 0 <= log y - log y' <= 2^-BITS / y', and 0 when y' = y), and
    log y' = 2 atanh((y' - 1)/(y' + 1)), with |(y' - 1)/(y' + 1)| <= 1/3."""
    x = Fraction(x)
    assert x > 0
    k = x.numerator.bit_length() - x.denominator.bit_length()
    y = x / Fraction(2) ** k
    yd = Fraction(int(y * 2 ** BITS), 2 ** BITS)
    rnd = Fraction(0) if yd == y else Fraction(1, 2 ** BITS) / yd
    ly = Cut.exact(2) * _atanh_cut((yd - 1) / (yd + 1))
    return Cut.exact(k) * LOG2 + ly + Cut(Fraction(0), rnd)


def _poly_ball(p: fmpq_poly, x: arb) -> arb:
    """Horner on a ball: a rigorous Arb enclosure of p(x)."""
    acc = arb(0)
    for c in reversed(p.coeffs()):
        acc = acc * x + arb(c)
    return acc


class Point:
    """q0 and the derived balls h = q - 1/q, z = q^3/(q^2 + 1) at PREC bits."""

    def __init__(self, q: arb):
        with ctx.workprec(PREC):
            self.q = q
            self.h = q - 1 / q
            self.z = q**3 / (q**2 + 1)


def abs_skein_product(z_p: int, n_n: int, pt: Point) -> Cut:
    """prod_i |z m00 + m10| over the non-zero chain values: the exact argument of the
    log-sum of master_atlas_jacobian_80dps._tm_log_abs_skein (log of a product = sum of logs).
    The transfer entries m00, m10 are exact polynomials in h = q - 1/q; since z is not in
    Q(h) (q -> -1/q fixes h, not z), z m00 + m10 vanishes identically iff m00 = m10 = 0."""
    h = fmpq_poly([0, 1])
    half = fmpq(1, 2)
    types = ["p"] * z_p + ["n"] * n_n
    a = z_p + n_n
    with ctx.workprec(PREC):
        prod = arb(1)
        for i in range(a - 1):
            m00, m01, m10, m11 = fmpq_poly([1]), fmpq_poly([]), fmpq_poly([]), fmpq_poly([1])
            for j in range(i + 1, a):
                if types[i] == "p" and types[j] == "p":
                    d = fmpq_poly([])
                elif types[i] == "n" and types[j] == "n":
                    d = -h
                else:
                    d = -h * half
                t00, t01, t10, t11 = h + d, fmpq_poly([1]), fmpq_poly([1]), d
                m00, m01, m10, m11 = (m00 * t00 + m01 * t10, m00 * t01 + m01 * t11,
                                      m10 * t00 + m11 * t10, m10 * t01 + m11 * t11)
            if m00 == 0 and m10 == 0:
                continue
            v = pt.z * _poly_ball(m00, pt.h) + _poly_ball(m10, pt.h)
            assert not v.contains(0), "non-zero chain value not separated from 0"
            prod *= abs(v)
    return Cut.of_ball(prod)


def tau_poly(n: int) -> tuple[fmpq_poly, fmpq_poly]:
    """sigma^n = a(h) sigma + b(h) in H_2(q), exactly in Q[h]; tr_M(sigma^n) = a z + b."""
    h = fmpq_poly([0, 1])
    a, b = fmpq_poly([]), fmpq_poly([1])  # sigma^0 = 1
    for _ in range(n):
        a, b = a * h + b, a  # sigma^{k+1} = (a h + b) sigma + a
    return a, b


def tau(n: int, pt: Point) -> arb:
    a, b = tau_poly(n)
    with ctx.workprec(PREC):
        return _poly_ball(a, pt.h) * pt.z + _poly_ball(b, pt.h)


def weak_vertex(pt: Point) -> arb:
    """W(q) = tr_M((sigma_1 sigma_2)^5) in H_3(q) = q^2 (q^12 + q^8 - 1) / (q^2 + 1)^2
    (Lean QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm.weakVertexTraceR)."""
    q = pt.q
    with ctx.workprec(PREC):
        return q**2 * (q**12 + q**8 - 1) / (q**2 + 1) ** 2


def occupancy(x: int) -> int:
    n = x - max(m for m in MAGIC if m <= x)
    return n if n > 0 else x - max(m for m in MAGIC if m < x)


def main() -> None:
    pt = Point(q0_ball(PREC))  # proton-pin q0 (owner card 2026-12-26)
    q = Cut.of_ball(pt.q)
    lq = q.log()
    conv = (Cut.exact(1) - Cut.exact(1) / q) * Cut.exact(M_E_MEV / 3)
    lw = Cut.of_ball(weak_vertex(pt)).log() / lq
    rows = []
    for a, z_p in NUCLEI:
        n = a - z_p
        r_bare = (abs_skein_product(z_p + 1, n - 1, pt).log()
                  - abs_skein_product(z_p, n, pt).log()) / lq
        # shell = prod tau(n_dau) / tau(n_par); equal occupancies cancel exactly first
        num = [occupancy(z_p + 1), occupancy(n - 1)]
        den = [occupancy(z_p), occupancy(n)]
        for m in list(num):
            if m in den:
                num.remove(m)
                den.remove(m)
        d_shell = Cut.exact(0)
        for m in num:
            d_shell = d_shell + Cut.of_ball(tau(m, pt)).log()
        for m in den:
            d_shell = d_shell - Cut.of_ball(tau(m, pt)).log()
        d_shell = d_shell / lq
        q_pred = abs(r_bare + d_shell + lw) * conv
        q_ame = Fraction(AME_Q_MEV[a])
        rows.append({
            "A": a, "Z": z_p, "N": n,
            "occupancies_par_dau": [occupancy(z_p), occupancy(n), occupancy(z_p + 1), occupancy(n - 1)],
            "R_bare": r_bare.show(8), "Delta_shell": d_shell.show(8),
            "Q_pred_MeV": q_pred.show(6), "Q_AME2020_MeV": AME_Q_MEV[a],
            "rel_error_percent": ((q_pred - Cut.exact(q_ame)) / Cut.exact(q_ame / 100)).show(4),
        })
    taus = {}
    for n in (4, 5, 7, 8):
        t = Cut.of_ball(tau(n, pt))
        taus[n] = [t.show(6), (t.log() / lq).show(5)]
    out = {
        "q0": q.show(40), "z": Cut.of_ball(pt.z).show(12), "log_q_W": lw.show(6),
        "hbar_q_me_over_3_MeV": conv.show(8), "tau_log_q": taus, "rows": rows,
        # Top-level stamp: this producer reads the PROTON pin (q0_ball).
        "q0Anchor": "proton", "q0Value": q.show(50),
        "q0AnchorReason": "evaluates at qou_substrate.exact.q0_ball (the proton pin; owner card 2026-12-26)",
    }
    path = Path(__file__).with_name("shell-algorithm-qvalue.witness.json")
    atomic_write_json(path, out, indent=2, ensure_ascii=True)
    print(json.dumps(out, indent=2, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
