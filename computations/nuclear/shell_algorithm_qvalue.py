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

from mpmath import mpf, nstr

# Exact arithmetic (strangler nonexact-compute, milestone qou-sdx0): q0 is the exact
# rational 1109978595642739 / 10^15, every trace, skein product and ratio below is an
# exact Fraction, and the only transcendental step, log of a positive rational, is a
# closed-form cut (a rational interval with a proved remainder, `log_cut`).  The cut is
# narrowed to width < 2^-180, far below the 6 to 8 printed digits; mpmath only prints.
Q0_STR = "1.109978595642739"  # muon-pin q0 of the worked examples
Q0 = Fraction(Q0_STR)
M_E_MEV = Fraction("0.51099895000")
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

    def show(self, n: int) -> str:
        """n significant digits; the cut must be far narrower than the last digit."""
        mid = (self.lo + self.hi) / 2
        assert self.hi - self.lo <= abs(mid) * Fraction(1, 10 ** (n + 20)), "cut too wide"
        return nstr(mpf(mid), n)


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


def abs_skein_product(z_p: int, n_n: int, q: Fraction) -> Fraction:
    """prod_i |z m00 + m10| over the non-zero chain values: the exact argument of the
    log-sum of master_atlas_jacobian_80dps._tm_log_abs_skein (log of a product = sum of logs)."""
    ha = q - 1 / q
    z = q**3 / (q**2 + 1)
    types = ["p"] * z_p + ["n"] * n_n
    a = z_p + n_n
    prod = Fraction(1)
    for i in range(a - 1):
        m00, m01, m10, m11 = Fraction(1), Fraction(0), Fraction(0), Fraction(1)
        for j in range(i + 1, a):
            if types[i] == "p" and types[j] == "p":
                d = Fraction(0)
            elif types[i] == "n" and types[j] == "n":
                d = -ha
            else:
                d = -ha / 2
            t00, t01, t10, t11 = ha + d, Fraction(1), Fraction(1), d
            m00, m01, m10, m11 = (m00 * t00 + m01 * t10, m00 * t01 + m01 * t11,
                                  m10 * t00 + m11 * t10, m10 * t01 + m11 * t11)
        v = z * m00 + m10
        if v != 0:
            prod *= abs(v)
    return prod


def tau(n: int, q: Fraction) -> Fraction:
    h = q - 1 / q
    z = q**3 / (q**2 + 1)
    a, b = Fraction(0), Fraction(1)  # sigma^0 = 1
    for _ in range(n):
        a, b = a * h + b, a  # sigma^{k+1} = (a h + b) sigma + a
    return a * z + b


def weak_vertex(q: Fraction) -> Fraction:
    """W(q) = tr_M((sigma_1 sigma_2)^5) in H_3(q) = q^2 (q^12 + q^8 - 1) / (q^2 + 1)^2
    (Lean QOU.BraidsAndKnots.WeakVertexT35TraceClosedForm.weakVertexTraceR)."""
    return q**2 * (q**12 + q**8 - 1) / (q**2 + 1) ** 2


def occupancy(x: int) -> int:
    n = x - max(m for m in MAGIC if m <= x)
    return n if n > 0 else x - max(m for m in MAGIC if m < x)


def main() -> None:
    q = Q0
    lq = log_cut(q)
    conv = Cut.exact((1 - 1 / q) * M_E_MEV / 3)
    lw = log_cut(weak_vertex(q)) / lq
    rows = []
    for a, z_p in NUCLEI:
        n = a - z_p
        r_bare = log_cut(abs_skein_product(z_p + 1, n - 1, q) / abs_skein_product(z_p, n, q)) / lq
        shell = Fraction(1)
        for x0, x1 in ((z_p, z_p + 1), (n, n - 1)):
            shell *= tau(occupancy(x1), q) / tau(occupancy(x0), q)
        d_shell = log_cut(shell) / lq
        q_pred = abs(r_bare + d_shell + lw) * conv
        q_ame = Fraction(AME_Q_MEV[a])
        rows.append({
            "A": a, "Z": z_p, "N": n,
            "occupancies_par_dau": [occupancy(z_p), occupancy(n), occupancy(z_p + 1), occupancy(n - 1)],
            "R_bare": r_bare.show(8), "Delta_shell": d_shell.show(8),
            "Q_pred_MeV": q_pred.show(6), "Q_AME2020_MeV": AME_Q_MEV[a],
            "rel_error_percent": ((q_pred - Cut.exact(q_ame)) / Cut.exact(q_ame / 100)).show(4),
        })
    taus = {n: [Cut.exact(tau(n, q)).show(6), (log_cut(tau(n, q)) / lq).show(5)] for n in (4, 5, 7, 8)}
    out = {
        "q0": Q0_STR, "z": Cut.exact(q**3 / (q**2 + 1)).show(12), "log_q_W": lw.show(6),
        "hbar_q_me_over_3_MeV": conv.show(8), "tau_log_q": taus, "rows": rows,
    }
    path = Path(__file__).with_name("shell-algorithm-qvalue.witness.json")
    path.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out, indent=2))


if __name__ == "__main__":
    main()
