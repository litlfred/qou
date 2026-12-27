#!/usr/bin/env python3
"""Exact algebraic numbers for compute: a Z-polynomial and an exact root selector.

Milestone qou-sdx0, bean sdx8 (owner, 2026-12-04: "strangle on non-exact is not
just saddles, all compute"). This module replaces numeric root finders
(``mp.findroot``, ``mp.polyroots``, ``np.roots``, ``sp.nsolve``) wherever the
equation being solved is a polynomial with rational coefficients.

An ``AlgebraicNumber`` is

* its **minimal polynomial** over Q (primitive, integer coefficients, positive
  leading coefficient), and
* a **root selector**: the index of the root in sympy's exact ``CRootOf``
  ordering (real roots ascending, then complex roots by real part, then
  imaginary part), which carries an exact rational isolating interval (real)
  or rectangle (complex).

Nothing numeric is used to choose the root. The selector is decided by exact
interval arithmetic over Q (Sturm / Vincent-Collins-Akritas isolation inside
sympy). A decimal value is only ever produced at the end, by ``approx``, which
refines the exact isolating region to width below ``10^-(dps+5)`` and returns
its rational midpoint as an mpmath number: a closed-form cut with a proved
remainder, not an iterate.

Typical use::

    from exact_algebraic import roots, real_root_in, upper_half_root

    y1, y2, y3 = ...                       # the 5_2 shape cubic
    y3 = real_root_in([1, -2, 3, -1], 0, 1)          # the real root
    y1 = upper_half_root([1, -2, 3, -1])              # the geometric one
    y1.approx()                                       # mpc at mp.dps

Self-test: ``python3 computations/exact_algebraic.py``.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from typing import Sequence

import sympy as sp
import mpmath
from mpmath import mp

X = sp.Symbol("x")

Coeffs = Sequence[int | Fraction | sp.Rational]


def _poly(coeffs: Coeffs) -> sp.Poly:
    """Polynomial from coefficients, highest degree first (mpmath's convention)."""
    cs = [sp.Rational(c.numerator, c.denominator) if isinstance(c, Fraction)
          else sp.Rational(c) for c in coeffs]
    for c in cs:
        if not c.is_rational:
            raise TypeError(f"coefficient {c!r} is not rational: an algebraic number "
                            "needs a polynomial over Q")
    return sp.Poly(cs, X, domain="QQ")


def _primitive_int(p: sp.Poly) -> tuple[int, ...]:
    _, q = p.clear_denoms()
    q = q.primitive()[1]
    cs = [int(c) for c in q.all_coeffs()]
    if cs[0] < 0:
        cs = [-c for c in cs]
    return tuple(cs)


@dataclass(frozen=True)
class AlgebraicNumber:
    """A root of the irreducible integer polynomial ``minpoly``, selected exactly."""

    minpoly: tuple[int, ...]   # highest degree first, primitive, leading > 0
    index: int                 # CRootOf index of the root of ``minpoly``

    # --- structure -----------------------------------------------------------
    @property
    def degree(self) -> int:
        return len(self.minpoly) - 1

    @property
    def root(self) -> sp.CRootOf:
        return sp.CRootOf(sp.Poly(list(self.minpoly), X), self.index)

    @property
    def is_real(self) -> bool:
        return bool(self.root.is_real)

    def isolating_region(self):
        """The exact isolating interval (real) or rectangle (complex), rationals."""
        if self.root.is_Rational:
            v = Fraction(int(self.root.p), int(self.root.q))
            return (v, v)
        iv = self.root._get_interval()
        f = lambda v: Fraction(int(v.numerator), int(v.denominator))
        if self.is_real:
            return (f(iv.a), f(iv.b))
        return ((f(iv.ax), f(iv.ay)), (f(iv.bx), f(iv.by)))

    def conjugates(self) -> list["AlgebraicNumber"]:
        return [AlgebraicNumber(self.minpoly, k) for k in range(self.degree)]

    # --- the one place a decimal is produced ---------------------------------
    def approx(self, dps: int | None = None):
        """mpf / mpc at ``dps`` digits (default ``mp.dps``), from an exact cut.

        The isolating region is refined over Q to width < 10^-(dps+5); the value
        returned is its rational midpoint. The error is bounded by the region,
        not by a convergence heuristic.
        """
        dps = mp.dps if dps is None else dps
        r = self.root
        q = r if r.is_Rational else r.eval_rational(n=dps + 5)
        re_, im_ = sp.re(q), sp.im(q)
        with mp.workdps(dps + 10):
            v_re = mp.mpf(int(re_.p)) / int(re_.q)
            v_im = mp.mpf(int(im_.p)) / int(im_.q) if im_ != 0 else None
        # round once, to the caller's working precision
        return +v_re if v_im is None else +mp.mpc(v_re, v_im)

    def __str__(self) -> str:
        p = sp.Poly(list(self.minpoly), X).as_expr()
        return f"CRootOf({p}, {self.index})"


def roots(coeffs: Coeffs, multiplicity: bool = False) -> list[AlgebraicNumber]:
    """Every root of the polynomial, as exact algebraic numbers, in CRootOf order
    within each irreducible factor; factors ordered by degree then coefficients so
    the result is deterministic. A repeated root is listed once unless
    ``multiplicity`` is set (then as often as it occurs, e.g. for Mahler measure)."""
    p = _poly(coeffs)
    out: list[AlgebraicNumber] = []
    facs = sorted(((_primitive_int(f), m) for f, m in p.factor_list()[1]),
                  key=lambda t: (len(t[0]), t[0]))
    for mp_, m in facs:
        for k in range(len(mp_) - 1):
            out.extend([AlgebraicNumber(mp_, k)] * (m if multiplicity else 1))
    return out


def real_roots(coeffs: Coeffs) -> list[AlgebraicNumber]:
    """The real roots, sorted ascending by exact comparison."""
    rs = [r for r in roots(coeffs) if r.is_real]
    return sorted(rs, key=lambda r: r.root)  # sympy compares CRootOf exactly


def real_root_in(coeffs: Coeffs, lo, hi) -> AlgebraicNumber:
    """The unique real root in the closed rational interval [lo, hi].

    ``lo`` / ``hi`` must be exact (int, Fraction or str of a decimal / fraction);
    raises if the interval holds no root or more than one.
    """
    lo_, hi_ = sp.Rational(str(lo)), sp.Rational(str(hi))
    hit = [r for r in real_roots(coeffs) if lo_ <= r.root <= hi_]
    if len(hit) != 1:
        raise ValueError(f"[{lo}, {hi}] holds {len(hit)} real roots of {list(coeffs)}")
    return hit[0]


def upper_half_root(coeffs: Coeffs, which: int = 0) -> AlgebraicNumber:
    """The ``which``-th root with Im > 0 (CRootOf order: by Re, then Im)."""
    hit = [r for r in roots(coeffs)
           if not r.is_real and r.isolating_region()[0][1] > 0]  # rectangle above Im = 0
    return hit[which]


def all_roots_mp(coeffs: Coeffs, dps: int | None = None,
                 multiplicity: bool = False) -> list:
    """Every root as mpmath values, from exact cuts: real roots ascending, then
    the complex roots with Im > 0 by real part, then their conjugates in the same
    order. Drop-in for ``mp.polyroots`` on a polynomial over Q (whose order is not
    specified); pass ``multiplicity=True`` to keep repeated roots, as polyroots
    does."""
    rs = roots(coeffs, multiplicity)
    re_ = sorted((r for r in rs if r.is_real), key=lambda r: (r.root, r.minpoly))
    up = [r for r in rs if not r.is_real and r.isolating_region()[0][1] > 0]
    up_v = sorted((r.approx(dps) for r in up), key=lambda v: (v.real, v.imag))
    return [r.approx(dps) for r in re_] + up_v + [v.conjugate() for v in up_v]


def real_roots_mp(coeffs: Coeffs, dps: int | None = None) -> list:
    """The real roots, ascending, as mpf values from exact cuts."""
    return [r.approx(dps) for r in real_roots(coeffs)]


def from_expr(expr: sp.Expr, sym: sp.Symbol | None = None) -> AlgebraicNumber:
    """An explicit algebraic expression (radicals, CRootOf) as minpoly + selector.

    The selector is decided by exact containment of ``expr`` in the isolating
    regions (sympy compares algebraic numbers exactly)."""
    sym = sym or sp.Symbol("t")
    mpoly = sp.Poly(sp.minimal_polynomial(expr, sym), sym)
    ints = _primitive_int(mpoly)
    hit = [k for k in range(len(ints) - 1)
           if _same(sp.CRootOf(sp.Poly(list(ints), X), k), expr)]
    if len(hit) == 1:
        return AlgebraicNumber(ints, hit[0])
    raise ValueError(f"no root of {ints} equals {expr}")


def _same(r: sp.CRootOf, expr: sp.Expr) -> bool:
    # r and expr share the minimal polynomial; r == expr iff expr lies in r's
    # isolating region (which holds exactly one root of that polynomial).
    if r.is_Rational:
        return bool(sp.simplify(expr - r) == 0)
    iv = r._get_interval()
    Q = lambda v: sp.Rational(int(v.numerator), int(v.denominator))
    if r.is_real:
        if not expr.is_real:
            return False
        return bool(Q(iv.a) <= expr) and bool(expr <= Q(iv.b))
    re_, im_ = sp.re(expr), sp.im(expr)
    return (bool(Q(iv.ax) <= re_) and bool(re_ <= Q(iv.bx))
            and bool(Q(iv.ay) <= im_) and bool(im_ <= Q(iv.by)))


# -----------------------------------------------------------------------------
# Polynomials whose coefficients are evaluated quantities (functions of the pin
# q0, of pi, ...). The root is an algebraic function of those inputs; it is
# selected by a certified isolating interval, never by a seed or by proximity to
# a measured value.

def _iv_horner(coeffs_iv, x):
    acc = coeffs_iv[0]
    for c in coeffs_iv[1:]:
        acc = acc * x + c
    return acc


def certified_real_root(coeffs, lo, hi, dps: int | None = None):
    """The unique real root of ``sum coeffs[i] x^(n-i)`` in ``[lo, hi]``.

    Certified with mpmath interval arithmetic: the polynomial changes sign
    between ``lo`` and ``hi`` and its derivative's interval enclosure on
    ``[lo, hi]`` excludes 0, so the polynomial is strictly monotone there and
    the root is unique. The isolating interval is then halved under certified
    sign tests until its width is below ``10^-(dps+2)``; its midpoint is
    returned. Raises ``ValueError`` if either certificate fails.

    The coefficients are taken as exact at the working precision; the root is
    the algebraic function of them, evaluated as a cut.
    """
    dps = mp.dps if dps is None else dps
    iv = mpmath.iv
    old = iv.dps
    iv.dps = dps + 20
    try:
        cs = [iv.mpf(mp.mpf(c)) for c in coeffs]
        n = len(cs) - 1
        dcs = [cs[i] * (n - i) for i in range(n)]
        a, b = iv.mpf(mp.mpf(lo)), iv.mpf(mp.mpf(hi))
        pa, pb = _iv_horner(cs, a), _iv_horner(cs, b)
        if not ((pa.b < 0 < pb.a) or (pb.b < 0 < pa.a)):
            raise ValueError(f"no certified sign change on [{lo}, {hi}]")
        dp = _iv_horner(dcs, iv.mpf([mp.mpf(lo), mp.mpf(hi)]))
        if dp.a <= 0 <= dp.b:
            raise ValueError(f"derivative not certified nonzero on [{lo}, {hi}]")
        up = pa.b < 0  # increasing through the root
        with mp.workdps(dps + 15):
            x0, x1 = mp.mpf(lo), mp.mpf(hi)
            tol = mp.mpf(10) ** -(dps + 2)
            while x1 - x0 > tol:
                m = (x0 + x1) / 2
                if m == x0 or m == x1:
                    break
                pm = _iv_horner(cs, iv.mpf(m))
                if pm.a > 0:
                    x1, x0 = (m, x0) if up else (x1, m)
                elif pm.b < 0:
                    x0, x1 = (m, x1) if up else (x0, m)
                else:
                    x0 = x1 = m  # |P(m)| below working precision: m is the root
            r = (x0 + x1) / 2
        return +r
    finally:
        iv.dps = old


def schwinger_branch(T, H, c, s: int = 1, dps: int | None = None):
    """Perturbative root of the fixed-point cubic ``1/a = T + s*a*H*(1 - c*a)``.

    Equivalently ``s*c*H a^3 - s*H a^2 - T a + 1 = 0``. The branch is the one
    that continues the tree value ``a = 1/T`` at ``H = 0``: it is isolated in
    ``[(1 - e)/T, (1 + e)/T]`` with ``e = 4|H|/T^2 + 4|c|/T`` (the first-order
    shift is ``-s H/T^2``), where ``certified_real_root`` proves it is the
    unique root. Raises if the inputs leave the perturbative regime."""
    T, H, c = mp.mpf(T), mp.mpf(H), mp.mpf(c)
    e = 4 * abs(H) / T ** 2 + 4 * abs(c) / T
    if e >= mp.mpf(1) / 2:
        raise ValueError("outside the perturbative regime: no certified branch")
    coeffs = [s * c * H, -s * H, -T, 1]
    return certified_real_root(coeffs, (1 - e) / T, (1 + e) / T, dps)



def _certify_roots(coeffs, n, dps, extra):
    iv = mpmath.iv
    old = iv.dps
    iv.dps = dps + extra
    try:
        with mp.workdps(dps + extra):
            cs = [mp.mpmathify(c) for c in coeffs]
            zs = mp.polyroots(cs, maxsteps=200 + 20 * n, extraprec=4 * (dps + extra))
            ci = [iv.mpc(mp.mpc(c).real, mp.mpc(c).imag) for c in cs]
            zi = [iv.mpc(mp.mpc(z).real, mp.mpc(z).imag) for z in zs]
        rad = []
        for i in range(n):
            den = ci[0]
            for j in range(n):
                if j != i:
                    den = den * (zi[i] - zi[j])
            w = _iv_horner(ci, zi[i]) / den
            rad.append(mp.mpf(abs(w).b) * n)
        bound = mp.mpf(10) ** -dps
        for i in range(n):
            if not rad[i] < bound:
                raise ValueError(f"root {i}: inclusion radius {rad[i]} not below 1e-{dps}")
            for j in range(i + 1, n):
                if not mp.mpf(abs(zi[i] - zi[j]).a) > rad[i] + rad[j]:
                    raise ValueError(f"roots {i}, {j}: inclusion discs overlap")
    finally:
        iv.dps = old
    return zs, rad


def certified_poly_roots(coeffs, dps: int | None = None, radii: bool = False):
    """Every root of ``sum coeffs[i] x^(n-i)`` (real or complex coefficients that
    are evaluated quantities), each with a certified inclusion disc.

    The approximations come from ``mp.polyroots`` at ``dps + 20`` digits, in its
    order, so this is a drop-in for it. They are then CERTIFIED, not trusted: with
    ``w_i = p(z_i) / (a_n prod_{j != i} (z_i - z_j))`` (the Weierstrass correction),
    every root lies in the union of the discs ``|z - z_i| <= n |w_i|`` and each
    connected component of m discs holds exactly m roots (Braess-Hadeler inclusion
    theorem; Petkovic, *Point Estimation of Root Finding Methods*, 2008, Thm 3.1).
    The ``w_i`` are enclosed with mpmath interval arithmetic, and the call raises
    ``ValueError`` unless the discs are pairwise disjoint (so each holds exactly
    one root, counted with multiplicity: the roots are simple) and every radius is
    below ``10^-dps``.

    As in ``certified_real_root``, the coefficients are taken as exact at the
    working precision; each root is the algebraic function of them, evaluated as a
    cut with a proved remainder. A real or imaginary part below the certified
    radius or below the working precision is set to 0 (as ``mp.polyroots``'
    ``cleanup`` does), so a real root is returned as an ``mpf``; the roots come in
    ``mp.polyroots``' order at the working precision. With ``radii=True`` the
    radii that cover the returned values are returned as well."""
    dps = mp.dps if dps is None else dps
    n = len(coeffs) - 1
    if n < 1:
        return ([], []) if radii else []
    err = None
    for extra in (20, 60, 200):  # a badly conditioned polynomial needs more digits
        try:
            zs, rad = _certify_roots(coeffs, n, dps, extra)
            break
        except ValueError as e:
            err = e
    else:
        raise err
    # Keep mp.polyroots' own order at the working precision (callers index into
    # it): match each working-precision approximation to its certified root.
    low = mp.polyroots([mp.mpmathify(c) for c in coeffs], maxsteps=200 + 20 * n,
                       extraprec=4 * dps)
    order = [min(range(n), key=lambda k: abs(zs[k] - w)) for w in low]
    if sorted(order) != list(range(n)):
        raise ValueError("working-precision roots do not match the certified ones")
    out, rout = [], []
    eps = mp.mpf(10) ** -dps
    for k in order:
        z, r = mp.mpc(zs[k]), rad[k]
        # A real or imaginary part below the certified radius, or below the working
        # precision, is not resolved: report 0 for it, as mp.polyroots' ``cleanup``
        # does. The reported value then lies within r + t of the root.
        t = max(r, eps * max(1, abs(z)))
        re_ = z.real if abs(z.real) > t else mp.mpf(0)
        im_ = z.imag if abs(z.imag) > t else mp.mpf(0)
        out.append(+re_ if im_ == 0 else +mp.mpc(re_, im_))
        rout.append(r + t)
    rad = rout
    return (out, rad) if radii else out

# -----------------------------------------------------------------------------
def _self_test() -> int:
    fails = 0

    def chk(label, ok):
        nonlocal fails
        fails += not ok
        print(("  ok   " if ok else "  FAIL ") + label)

    # 5_2 shape cubic: one real root in (0, 1), a conjugate pair.
    y = roots([1, -2, 3, -1])
    chk("5_2 cubic is irreducible of degree 3", all(r.minpoly == (1, -2, 3, -1) for r in y))
    y3 = real_root_in([1, -2, 3, -1], 0, 1)
    chk("real root of y^3-2y^2+3y-1 = 0.4301597090019467...",
        abs(y3.approx() - mpmath.findroot(lambda y: y**3 - 2*y**2 + 3*y - 1, mp.mpf("0.43"), tol=mp.mpf(10) ** -40)) < mp.mpf(10) ** -28)
    y1 = upper_half_root([1, -2, 3, -1])
    v = y1.approx()
    chk("geometric root satisfies the cubic to 1e-45",
        abs(v ** 3 - 2 * v ** 2 + 3 * v - 1) < mp.mpf(10) ** -45)
    chk("Vieta: sum of the three exact roots = 2",
        abs(sum(r.approx() for r in y) - 2) < mp.mpf(10) ** -45)
    # plastic number: x^3 - x - 1
    rho = real_root_in([1, 0, -1, -1], 1, 2)
    chk("plastic number = 1.3247179572447460...",
        abs(rho.approx() - mp.mpf("1.32471795724474602596090885448")) < mp.mpf(10) ** -28)
    # reducible input: (x^2 - 2)(x - 3) factors, selection is still exact
    s2 = real_root_in([1, -3, -2, 6], 1, 2)
    chk("sqrt 2 selected from a reducible cubic, minpoly x^2-2", s2.minpoly == (1, 0, -2))
    chk("sqrt 2 to 50 digits", abs(s2.approx() - mp.sqrt(2)) < mp.mpf(10) ** -48)
    # from an explicit radical expression
    c = from_expr(sp.Rational(3, 4) - (5 + 4 * sp.sqrt(2)) * sp.sqrt(8 * sp.sqrt(2) - 11) / 4)
    chk("cos phi_0 (5_2 collision) has minpoly 16c^4-48c^3+28c^2+12c-31",
        c.minpoly == (16, -48, 28, 12, -31))
    try:
        real_root_in([1, 0, -1, -1], 2, 3)
        chk("empty interval raises", False)
    except ValueError:
        chk("empty interval raises", True)
    # certified root of a cubic with evaluated coefficients (Form B shape)
    T = 137 + mp.mpf(2) / (3 * mp.pi)
    H = mp.mpf(2) / (8 * mp.pi)
    a = schwinger_branch(T, H, mp.mpf("0.04"))
    chk("Schwinger branch solves 1/a = T + aH(1 - c a) to 1e-45",
        abs(1 / a - (T + a * H * (1 - mp.mpf("0.04") * a))) < mp.mpf(10) ** -45)
    chk("certified root of x^2 - 2 on [1, 2] = sqrt 2",
        abs(certified_real_root([1, 0, -2], 1, 2) - mp.sqrt(2)) < mp.mpf(10) ** -48)
    print(f"{'PASS' if not fails else 'FAIL'}: {fails} failure(s)")
    return 1 if fails else 0


def _self_test_at_50() -> int:
    with mp.workdps(50):  # the checks below are stated to 45-50 digits
        return _self_test()


if __name__ == "__main__":
    raise SystemExit(_self_test_at_50())
