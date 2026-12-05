"""Closed-form cuts: exact series with a proved remainder, in place of quadrature.

Milestone qou-sdx0, beans qou-sdx9 (quadrature and truncated series to closed forms
or closed-form cuts). Owner, 2026-12-04: "strangle on non-exact is not just saddles,
all compute".

A *cut* here is a rational-endpoint enclosure [lo, hi] of a closed-form quantity:
the closed form is an explicit series, the finite part is evaluated in interval
arithmetic (mpmath ``iv``, outward rounding), and the tail is added as the interval
[-R, R] where R is a PROVED bound written next to the series. No numeric quadrature,
no step-size heuristic, no "stop when the term looks small": the number of terms is
read off the remainder bound. Every routine returns a ``Cut``; callers that need a
point use ``Cut.mid`` and may assert ``Cut.width``.

Closed forms used (each one is the series a Lean file in the polylog library proves):

* Clausen Cl_2 on (0, 2 pi), Bernoulli jet (QOU/Transcendental/MathlibExt/Polylog/
  Clausen.lean, BernoulliJet.lean; PRs 11460, 11469):

      Cl_2(t) = t - t log t + sum_{k>=1} |B_2k| t^(2k+1) / (2k (2k+1)!),   0 < t < 2 pi.

  Remainder: |B_2k| = 2 (2k)! zeta(2k) / (2 pi)^(2k) and zeta(2k) <= zeta(2) < 2, so
  the k-th term is at most 4 t rho^k / (2k (2k+1)) with rho = (t / 2 pi)^2, and the
  tail after K terms is at most 4 t rho^(K+1) / ((2K+2)(2K+3)(1 - rho)).
  We reflect to 0 < t <= pi first (Cl_2(2 pi - t) = -Cl_2(t)), so rho <= 1/4.

* Lobachevsky Lambda(t) = -int_0^t log|2 sin u| du = Cl_2(2t) / 2.

* Catalan G = Cl_2(pi/2) (Polylog/Clausen.lean, `clausen_two_pi_div_two`).

* Symmetric q-dilogarithm as a q-Pochhammer logarithm. With [n]_q the symmetric
  q-integer, h = q - 1/q and c_m = q^-(2m+1), the Lambert identity
  1/[n]_q = h sum_{m>=0} c_m^n gives, for |z| < q,

      Li_2^q(z) = sum_{n>=1} z^n / (n [n]_q) = -h sum_{m>=0} log(1 - z c_m)
                = -h log (z/q ; q^-2)_inf.

  The right side is the analytic continuation past |z| = q: each factor has one
  logarithmic branch point at z = q^(2m+1), and the +i0 / -i0 prescription on the
  path gives log(1 - x -/+ i0) = log|1 - x| -/+ i pi for x > 1. So the imaginary part
  is EXACT: +branch * pi * h * #{m : z > q^(2m+1)}. Remainder for the real part,
  with x_m = |z| c_m < 1 for m >= M and r = q^-2:
      |sum_{m>=M} log(1 - x_m)| <= sum x_m/(1 - x_m) <= x_M / ((1 - x_M)(1 - r)).
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache

import mpmath as mp
from mpmath.libmp import mpf_pos

iv = mp.iv


@dataclass(frozen=True)
class Cut:
    """A closed-form cut: lo <= value <= hi, endpoints exact binary rationals."""

    lo: mp.mpf
    hi: mp.mpf

    @property
    def mid(self) -> mp.mpf:
        return (self.lo + self.hi) / 2

    @property
    def width(self) -> mp.mpf:
        return self.hi - self.lo

    def contains(self, x) -> bool:
        return self.lo <= x <= self.hi

    @classmethod
    def of(cls, x) -> "Cut":
        """Round an interval OUTWARD to the working precision (lo down, hi up)."""
        a, b = x._mpi_
        prec = mp.mp.prec
        return cls(mp.mpf(mpf_pos(a, prec, "f")), mp.mpf(mpf_pos(b, prec, "c")))


def _sync_prec() -> None:
    iv.prec = mp.mp.prec + 20


def _tol():
    return iv.mpf(2) ** (-mp.mp.prec - 4)


@lru_cache(maxsize=None)
def bernoulli_exact(n: int) -> Fraction:
    """B_n as an exact rational (Akiyama-Tanigawa), B_1 = +1/2 convention."""
    a = [Fraction(0)] * (n + 1)
    for m in range(n + 1):
        a[m] = Fraction(1, m + 1)
        for j in range(m, 0, -1):
            a[j - 1] = j * (a[j - 1] - a[j])
    return a[0]


def _frac(x: Fraction):
    return iv.mpf(x.numerator) / x.denominator


def _clausen2_iv(t):
    """Cl_2(t) for an interval t inside (0, pi], with the proved Bernoulli tail."""
    two_pi = 2 * iv.pi
    rho = (t / two_pi) ** 2
    rho_hi = iv.mpf(rho.b)
    if not rho_hi < iv.mpf("0.2501"):
        raise ValueError("Clausen cut needs 0 < t <= pi after reflection")
    total = t - t * iv.log(t)
    tol = _tol()
    k = 0
    while True:
        k += 1
        b = abs(bernoulli_exact(2 * k))
        fact = mp.factorial(2 * k + 1)
        total += _frac(b) * t ** (2 * k + 1) / (2 * k * iv.mpf(fact))
        tail = 4 * t * rho_hi ** (k + 1) / ((2 * k + 2) * (2 * k + 3) * (1 - rho_hi))
        if iv.mpf(tail.b) < tol:
            return total + iv.mpf([-tail.b, tail.b])


def clausen2(t_over_pi) -> Cut:
    """Cl_2(pi * r) for an exact rational r (Fraction, int or str), 0 < r < 2.

    The argument is a rational multiple of pi, as every saddle and volume in the
    corpus is (4_1: pi/3, Whitehead: pi/4, Borromean: pi/4, ...)."""
    _sync_prec()
    r = Fraction(t_over_pi)
    if not 0 < r < 2:
        raise ValueError("clausen2 cut: need 0 < t/pi < 2")
    sign = 1
    if r > 1:
        r, sign = 2 - r, -1
    if r == 1:
        return Cut(mp.mpf(0), mp.mpf(0))
    t = iv.pi * _frac(r)
    return Cut.of(sign * _clausen2_iv(t))


def lobachevsky(t_over_pi) -> Cut:
    """Lambda(pi * r) = Cl_2(2 pi r) / 2, r rational, Lambda pi-periodic and odd."""
    r = Fraction(t_over_pi)
    r2 = (2 * r) % 2
    if r2 == 0:
        return Cut(mp.mpf(0), mp.mpf(0))
    c = clausen2(r2)
    return Cut(c.lo / 2, c.hi / 2)


def catalan() -> Cut:
    """Catalan's constant G = Cl_2(pi/2), as a closed-form cut."""
    return clausen2(Fraction(1, 2))


def li2q_pochhammer(z, q, branch: int = +1):
    """Li_2^q(z) = -h log(z/q; q^-2)_inf for real z, continued past z = q.

    Returns (re: Cut, im: exact mpf). ``branch`` = +1 is the +i0 path (upper
    half plane), -1 the -i0 path. The imaginary part is exactly
    branch * pi * h * N with N = #{m >= 0 : z > q^(2m+1)} (a closed form, not a
    cut). Raises at a branch point z = q^(2m+1)."""
    _sync_prec()
    qv = iv.mpf(q)
    qi = 1 / qv
    h = qv - qi
    zv = iv.mpf(z)
    r = qi ** 2
    r_hi = iv.mpf(r.b)
    if not r_hi < 1:
        raise ValueError("li2q_pochhammer needs q > 1")
    tol = _tol()
    total = iv.mpf(0)
    crossed = 0
    c = qi
    m = 0
    while True:
        x = zv * c
        one_minus = 1 - x
        if one_minus.a <= 0 <= one_minus.b:
            raise ValueError(f"z sits on the branch point q^{2 * m + 1}")
        if one_minus.b < 0:
            crossed += 1
            total += iv.log(-one_minus)
        else:
            total += iv.log(one_minus)
        m += 1
        c = c * r
        xa = abs(zv) * c
        xa_hi = iv.mpf(xa.b)
        if xa_hi < 1:
            tail = xa_hi / ((1 - xa_hi) * (1 - r_hi))
            if iv.mpf(tail.b) < tol:
                total += iv.mpf([-tail.b, tail.b])
                break
    re = Cut.of(-h * total)
    hm = mp.mpf(q) - 1 / mp.mpf(q)
    im = branch * mp.pi * hm * crossed
    return re, im


def li2q_value(z, q, branch: int = +1):
    """Point value of the closed form: mpf when z < q, mpc past the branch point."""
    re, im = li2q_pochhammer(z, q, branch)
    if im == 0:
        return re.mid
    return mp.mpc(re.mid, im)


def geometric_bracket_sum(q):
    """sum_{k>=0} [k+1]_q t^k at t = 1/[2]_q, closed form 1/((1 - q t)(1 - t/q)).

    Exact rational function of q (no series): the generating function of the
    symmetric q-integers. Equals [2]_q^2 identically (sympy check in
    mtower_slot_diagnostics `sum_w_exact`)."""
    q = mp.mpf(q)
    t = 1 / (q + 1 / q)
    return 1 / ((1 - q * t) * (1 - t / q))


def logsine_phi_integral(a_over_pi, b_over_pi):
    """int_{pi a}^{pi b} [log(2 sin u) - log u] du in closed form, 0 <= a < b <= 1.

    With Lambda(t) = -int_0^t log|2 sin u| du (Lobachevsky) and the elementary
    antiderivative u log u - u of log u:
        = Lambda(pi a) - Lambda(pi b) - [u log u - u]_{pi a}^{pi b},
    where u log u - u -> 0 at u = 0. The two Lambda values are Clausen cuts at
    rational multiples of pi; the rest is elementary. Returns an mpf (the cut
    midpoint; the cut width is below 2^-prec)."""
    a, b = Fraction(a_over_pi), Fraction(b_over_pi)
    if not 0 <= a < b <= 1:
        raise ValueError("need 0 <= a < b <= 1")

    def elem(r: Fraction):
        if r == 0:
            return mp.mpf(0)
        u = mp.pi * r.numerator / r.denominator
        return u * mp.log(u) - u

    la = lobachevsky(a).mid if a != 0 else mp.mpf(0)
    lb = lobachevsky(b).mid
    return la - lb - (elem(b) - elem(a))


# ── Exact symbolic integrals and sums (sympy), in place of quad / nsum ──────────────

def _sp():
    import sympy as sp
    return sp


def u_hat_exact(pieces, k: int):
    """Chebyshev-U coefficient (2/pi) int_0^pi h(2 cos t) sin(k t) sin t dt, EXACT.

    ``pieces`` is a list of (expr, a, b) with expr a sympy expression in
    ``T`` (the symbol below) for h(2 cos t) on [a, b]; a piecewise h (e.g.
    |2 cos t|, sign(cos t)) is given as its elementary pieces split at the
    kink. Every integrand is a polynomial in t times products of sin/cos of
    integer multiples of t, so sympy returns the exact antiderivative: no
    quadrature, no step size. Returns a sympy number (rational combination of
    1/pi and rationals)."""
    sp = _sp()
    total = sum(sp.integrate(e * sp.sin(k * T) * sp.sin(T), (T, a, b)) for e, a, b in pieces)
    return sp.simplify(2 / sp.pi * total)


def rational_series_exact(term, m=None):
    """sum_{m>=0} term(m) for a rational term, EXACT, by its partial-sum closed form.

    sympy's partial fractions turn the partial sum S_M into a closed rational
    function of M (telescoping), whose limit is exact. Returns (limit, S_M)."""
    sp = _sp()
    if m is None:
        m = sp.Symbol("m", integer=True, nonnegative=True)
    M = sp.Symbol("M", integer=True, nonnegative=True)
    S = sp.simplify(sp.summation(sp.apart(term(m), m), (m, 0, M)))
    return sp.limit(S, M, sp.oo), S


def to_mpf(x):
    """A sympy exact number as an mpf at the working precision."""
    return mp.mpf(_sp().N(x, mp.mp.dps + 10))


def _make_T():
    sp = _sp()
    return sp.Symbol("t", real=True)


try:
    T = _make_T()
except ImportError:  # sympy absent: the exact-integral helpers are unavailable
    T = None


def _h_pieces():
    """sympy pieces of the h(2 cos t) functions the Delta-lambda CLT files use."""
    sp = _sp()
    half = sp.pi / 2
    omega = (4 / sp.pi) * (sp.cos(T) * (sp.pi / 2 - T) + sp.sin(T))  # VKLS limit shape
    return {
        "Omega": [(omega, 0, sp.pi)],
        "absx": [(2 * sp.cos(T), 0, half), (-2 * sp.cos(T), half, sp.pi)],  # |2 cos t|
        "x2": [((2 * sp.cos(T)) ** 2, 0, sp.pi)],
        "sign_cos": [(sp.Integer(1), 0, half), (sp.Integer(-1), half, sp.pi)],
    }


def u_hat_named(name: str, k: int):
    """u_hat_exact for a named h (Omega, absx, x2, sign_cos), as an mpf."""
    return to_mpf(u_hat_exact(_h_pieces()[name], k))
