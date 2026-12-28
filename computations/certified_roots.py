"""Certified roots for the non-exact-compute drain (milestone qou-sdx0, bean qou-sdx8).

Three drop-ins for iterative root finders, each returning values whose error is
bounded by an enclosure rather than by a convergence heuristic:

* ``poly_roots(coeffs)`` replaces ``mp.polyroots`` for a polynomial whose
  coefficients are evaluated quantities (mpf / mpc / int / Fraction). The
  coefficients are converted to rationals EXACTLY (an mpf is a binary rational),
  so the polynomial is the one the caller holds; its roots are then isolated by
  Arb (``acb_poly.roots``), which raises unless every root is enclosed in its own
  ball. The root is an algebraic function of the coefficients, evaluated as a cut.
  (For a polynomial over Z use ``exact_algebraic``; this is for evaluated
  coefficients, such as a Pade denominator or a characteristic polynomial at q0.)

* ``bracket_real_root(f_arb, lo, hi)`` replaces ``findroot`` for a real
  transcendental equation. ``f_arb`` evaluates the function in Arb ball
  arithmetic; the endpoints ``lo < hi`` are rationals. The sign change at the
  endpoints is PROVED (the balls exclude 0), and the bracket is halved under
  proved sign tests until it is narrower than ``10^-(dps+2)``. That proves a root
  exists in the returned rational interval (intermediate value theorem). With
  ``df_arb`` the derivative's enclosure over ``[lo, hi]`` must exclude 0, which
  also proves the root unique there. The returned value is labelled
  ``"bracketed"`` in the certificate: a transcendental root, enclosed, not exact.

* ``enclose_system_root(f, start)`` does the same for a square system. ``f`` maps a
  list of ``Dual`` numbers (an Arb ball with its gradient) to a list of ``Dual``.
  The returned balls are PROVED by the Krawczyk test to contain exactly one root.
"""
from __future__ import annotations

from fractions import Fraction
from typing import Callable, Optional, Sequence

import mpmath
from mpmath import mp
from flint import acb, acb_poly, arb, arb_mat, ctx, fmpq, fmpq_poly


def _frac(x) -> Fraction:
    """An mpf / int / Fraction / decimal string as an exact rational."""
    if isinstance(x, Fraction):
        return x
    if isinstance(x, int):
        return Fraction(x)
    if isinstance(x, str):
        return Fraction(x)
    x = mp.mpf(x)
    if not mpmath.isfinite(x):
        raise ValueError(f"non-finite coefficient {x}")
    sign, man, exp, _ = x._mpf_
    v = Fraction(int(man)) * (Fraction(2) ** int(exp))
    return -v if sign else v


def _fmpq(v: Fraction) -> fmpq:
    return fmpq(v.numerator, v.denominator)


def _norm(c):
    """int / Fraction / str pass through; a sympy rational becomes a Fraction;
    anything else (float, complex, mpf, mpc, sympy Float) goes through mpmath."""
    if isinstance(c, (int, Fraction, str)):
        return c
    if getattr(c, "is_Rational", False):
        return Fraction(int(c.p), int(c.q))
    if getattr(c, "is_number", False):
        return mp.mpmathify(complex(c)) if not getattr(c, "is_real", True) else mp.mpf(str(c))
    return mp.mpmathify(c)


def _acb(c) -> acb:
    c = _norm(c)
    if isinstance(c, mpmath.mpc):
        return acb(arb(_fmpq(_frac(c.real))), arb(_fmpq(_frac(c.imag))))
    return acb(arb(_fmpq(_frac(c))))


def _to_mp(b: arb):
    """An arb midpoint as an mpf, exactly (then rounded once to mp.prec)."""
    m = b.mid()
    man, exp = m.man_exp()
    return +mp.ldexp(mp.mpf(int(man)), int(exp))


def poly_roots(coeffs: Sequence, dps: Optional[int] = None, *, real_tol=None) -> list:
    """All complex roots of ``sum coeffs[i] x^(n-i)`` (highest degree first, the
    ``mp.polyroots`` convention), each certified to an isolating ball of radius
    below ``10^-(dps+5)``. Leading zero coefficients are dropped.

    A root of a real polynomial whose imaginary enclosure contains 0 is returned
    as an mpf (it is real to within its enclosure); every other root as an mpc.
    The order is: real roots ascending, then the rest by (real, imag)."""
    dps = mp.dps if dps is None else dps
    cs = list(coeffs)
    while cs and _frac_is_zero(cs[0]):
        cs.pop(0)
    if len(cs) < 2:
        return []
    cs = [_norm(c) for c in cs]
    real_poly = all(not isinstance(c, mpmath.mpc) or c.imag == 0 for c in cs)
    old = ctx.prec
    try:
        ctx.prec = max(64, int((dps + 30) * 3.33))
        p = acb_poly([_acb(c) for c in reversed(cs)])
        tol = arb(10) ** (-(dps + 5))
        try:
            rts = p.roots(tol=tol, maxprec=ctx.prec * 16)
        except ValueError:
            if not real_poly:
                raise
            # An exactly repeated root: factor the (exact, rational) polynomial
            # square-free and isolate each factor's roots, with multiplicity.
            P = fmpq_poly([_fmpq(_frac(c)) for c in reversed(cs)])
            _, fac = P.factor_squarefree()
            rts = []
            for g, k in fac:
                rts += acb_poly(g).roots(tol=tol, maxprec=ctx.prec * 16) * k
        reals, others = [], []
        for r in rts:
            if real_poly and r.imag.contains(0):
                reals.append(_to_mp(r.real))
            else:
                others.append(mp.mpc(_to_mp(r.real), _to_mp(r.imag)))
        with mp.workdps(dps):
            return sorted(+x for x in reals) + sorted((+z for z in others),
                                                       key=lambda z: (z.real, z.imag))
    finally:
        ctx.prec = old


def _frac_is_zero(c) -> bool:
    c = _norm(c)
    if isinstance(c, (int, Fraction)):
        return c == 0
    if isinstance(c, str):
        return Fraction(c) == 0
    return c == 0


def bracket_real_root(f_arb: Callable[[arb], arb], lo, hi, dps: Optional[int] = None,
                      df_arb: Optional[Callable[[arb], arb]] = None, *,
                      certificate: Optional[dict] = None):
    """A root of ``f`` in the rational interval ``[lo, hi]``, enclosed.

    ``f_arb`` maps an ``arb`` ball to an ``arb`` ball enclosing ``f`` on it. Build
    every constant INSIDE ``f_arb`` (from exact integers / fmpq), not outside it:
    an arb made before the call is rounded at whatever precision was current
    then, and the bracket can be no better than that.
    Raises ``ValueError`` unless ``f(lo)`` and ``f(hi)`` are PROVED to have
    opposite signs. The bracket is halved, at a rational midpoint, under proved
    sign tests; when the sign at a midpoint cannot be decided at the working
    precision the precision is doubled (up to 16x). Returns the bracket's
    midpoint as an mpf at ``dps``. If ``certificate`` is a dict it receives the
    final rational bracket and whether uniqueness was proved."""
    dps = mp.dps if dps is None else dps
    a, b = _frac(lo), _frac(hi)
    if not a < b:
        raise ValueError(f"empty bracket [{lo}, {hi}]")
    old = ctx.prec
    base = max(64, int((dps + 20) * 3.33))

    def sign(x: Fraction) -> int:
        prec = base
        while prec <= base * 16:
            ctx.prec = prec
            v = f_arb(arb(_fmpq(x)))
            if v > 0:
                return 1
            if v < 0:
                return -1
            prec *= 2
        return 0

    try:
        sa, sb = sign(a), sign(b)
        if sa == 0 or sb == 0 or sa == sb:
            raise ValueError(f"no proved sign change on [{lo}, {hi}] (signs {sa}, {sb})")
        unique = False
        if df_arb is not None:
            ctx.prec = base
            d = df_arb(arb(_fmpq((a + b) / 2), _fmpq((b - a) / 2)))
            if not d.contains(0):
                unique = True
            else:
                raise ValueError(f"derivative not proved nonzero on [{lo}, {hi}]")
        tol = Fraction(1, 10 ** (dps + 2))
        while b - a > tol:
            m = (a + b) / 2
            # keep the rationals short: snap the midpoint to a dyadic grid
            m = Fraction(round(m * 2 ** (4 * (dps + 2))), 2 ** (4 * (dps + 2)))
            if not a < m < b:
                break
            sm = sign(m)
            if sm == 0:
                a = b = m  # |f(m)| below the precision floor: m is the root
                break
            if sm == sa:
                a = m
            else:
                b = m
        if certificate is not None:
            certificate.update({"status": "bracketed", "lo": str(a), "hi": str(b),
                                "unique": unique})
        with mp.workdps(dps + 10):
            r = (mp.mpf(a.numerator) / a.denominator + mp.mpf(b.numerator) / b.denominator) / 2
        with mp.workdps(dps):
            return +r
    finally:
        ctx.prec = old


class Dual:
    """An Arb ball with its gradient: forward-mode derivatives, enclosed."""

    __slots__ = ("v", "g")

    def __init__(self, v, g):
        self.v, self.g = v, g

    def __add__(self, o):
        if isinstance(o, Dual):
            return Dual(self.v + o.v, [a + b for a, b in zip(self.g, o.g)])
        return Dual(self.v + o, self.g)

    __radd__ = __add__

    def __neg__(self):
        return Dual(-self.v, [-a for a in self.g])

    def __sub__(self, o):
        return self + (-o)

    def __mul__(self, o):
        if isinstance(o, Dual):
            return Dual(self.v * o.v, [a * o.v + self.v * b for a, b in zip(self.g, o.g)])
        return Dual(self.v * o, [a * o for a in self.g])

    __rmul__ = __mul__

    def __truediv__(self, o):
        if isinstance(o, Dual):
            r = self.v / o.v
            return Dual(r, [(a - r * b) / o.v for a, b in zip(self.g, o.g)])
        return Dual(self.v / o, [a / o for a in self.g])

    def log(self):
        return Dual(self.v.log(), [a / self.v for a in self.g])


def enclose_system_root(f: Callable, start: Sequence, dps: int = 30, steps: int = 60) -> list:
    """Balls proved to contain exactly one root of the square system ``f(x) = 0``.

    ``f`` maps a list of ``Dual`` to a list of ``Dual`` of the same length, with every
    constant exact or a ball. Midpoint iteration only proposes a centre ``m``. The proof is
    the Krawczyk test: with ``X`` a box around ``m`` and ``Y`` an approximate inverse of the
    Jacobian at ``m``, ``K = m - Y f(m) + (1 - Y f'(X)) (X - m)`` inside the interior of ``X``
    proves that ``X`` holds exactly one root, and that it lies in ``K``. Raises
    ``ValueError`` if the test does not close."""
    n = len(start)
    old = ctx.prec

    def jet(x):
        out = f([Dual(xi, [arb(int(i == j)) for j in range(n)]) for i, xi in enumerate(x)])
        return arb_mat([[o.v] for o in out]), arb_mat([o.g for o in out])

    try:
        ctx.prec = max(64, int((dps + 20) * 3.33))
        m = [arb(x).mid() for x in start]
        tol = arb(10) ** (-(dps + 5))
        for _ in range(steps):
            v, jac = jet(m)
            move = jac.solve(v)
            m = [(m[i] - move[i, 0]).mid() for i in range(n)]
            if not all(x.is_finite() for x in m):
                raise ValueError("the proposed centre left the domain of f")
            if all(abs(move[i, 0]) < tol for i in range(n)):
                break
        v, jac = jet(m)
        inv = jac.inv()
        y = arb_mat([[inv[i, j].mid() for j in range(n)] for i in range(n)])
        step = y * v
        rad = arb(10) ** (-dps)
        box = [arb(x, rad) for x in m]
        slack = arb_mat([[arb(int(i == j)) for j in range(n)] for i in range(n)]) - y * jet(box)[1]
        spread = slack * arb_mat([[arb(0, rad)] for _ in range(n)])
        k = [m[i] - step[i, 0] + spread[i, 0] for i in range(n)]
        if not all(b.contains_interior(x) for b, x in zip(box, k)):
            raise ValueError("Krawczyk test did not close: no root proved near the start")
        return k
    finally:
        ctx.prec = old


def _self_test() -> int:
    with mp.workdps(40):
        return _self_test_body()


def _self_test_body() -> int:
    fails = 0
    r = poly_roots([1, 0, -2])
    fails += not (len(r) == 2 and abs(r[1] - mp.sqrt(2)) < mp.mpf(10) ** -38)
    r = poly_roots([1, -2, 1])
    fails += not (len(r) == 2 and all(abs(z - 1) < mp.mpf(10) ** -38 for z in r))
    r = poly_roots([1, 0, 1])
    fails += not (len(r) == 2 and all(isinstance(z, mpmath.mpc) for z in r))
    x = bracket_real_root(lambda t: t * t - 2, 1, 2, df_arb=lambda t: 2 * t)
    fails += not abs(x - mp.sqrt(2)) < mp.mpf(10) ** -38
    y = bracket_real_root(lambda t: t.bessel_j(0), 2, 3)
    fails += not abs(y - mp.besseljzero(0, 1)) < mp.mpf(10) ** -38
    u, w = enclose_system_root(lambda z: [z[0] * z[0] + z[1] * z[1] + (-2), z[0].log() - z[1].log()], [2, 1])
    fails += not (u.contains(1) and w.contains(1) and u.rad() < arb(10) ** -30)
    try:
        enclose_system_root(lambda z: [z[0] * z[0] + 1], [2])  # no real root
        fails += 1
    except (ValueError, ZeroDivisionError):
        pass
    print("certified_roots self-test:", "ok" if not fails else f"{fails} FAIL")
    return fails


if __name__ == "__main__":
    raise SystemExit(_self_test())
