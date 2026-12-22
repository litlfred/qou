#!/usr/bin/env python3
"""A rational bracket with a proved sign change, for a TRANSCENDENTAL equation.

Bean qou-sdx8 (slice qou-y3xi), milestone qou-sdx0. A root of a polynomial over
Q is produced exactly by ``exact_algebraic`` (a Z-polynomial and an isolating
interval). An equation such as ``Cl_2(theta) = c`` or ``pi (sinh 2R - 2R) = V``
is not polynomial, so its root is not an algebraic number. The rule for those:
the numeric solve stays, but the root is first BRACKETED in a rational interval
``[lo, hi]`` on which

* ``g(lo)`` and ``g(hi)`` have opposite signs, PROVED in Arb ball arithmetic
  (python-flint): the balls exclude 0, so the sign is certain, not sampled; and
* optionally ``g'`` on the whole interval ``[lo, hi]`` is a ball that excludes
  0, so ``g`` is strictly monotone there and the root is unique.

The numerically refined value is then required to lie in the bracket
(``RationalBracket.require``). A value carried this way is labelled
"transcendental root, bracketed" in the producer, never "exact".

Self-test: ``python3 computations/rational_bracket.py``.
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from typing import Callable

import mpmath
from flint import arb, ctx

LABEL = ("transcendental root: numeric refinement inside a rational bracket "
         "with an Arb-proved sign change (computations/rational_bracket.py)")


def q_arb(x) -> arb:
    """An exact rational (Fraction, int, or decimal string) as an Arb ball."""
    f = Fraction(x)
    return arb(f.numerator) / arb(f.denominator)


def mp_arb(x) -> arb:
    """An mpmath real, taken as exact at its working precision, as an Arb ball."""
    m, e = mpmath.mpf(x).man_exp
    return arb(int(m)) * arb(2) ** int(e)


def _sign(b: arb) -> int:
    if b > 0:
        return 1
    if b < 0:
        return -1
    return 0  # the ball contains 0: the sign is not proved


@dataclass(frozen=True)
class RationalBracket:
    lo: Fraction
    hi: Fraction
    sign_lo: int          # proved sign of g(lo); g(hi) has the other one
    monotone: bool        # g' proved nonzero on [lo, hi] (root unique)

    def require(self, x):
        """Return ``x`` after checking ``lo <= x <= hi`` exactly (Fractions)."""
        v = mpmath.mpf(x)
        m, e = v.man_exp
        fx = Fraction(int(m)) * (Fraction(2) ** int(e))
        if not (self.lo <= fx <= self.hi):
            raise ArithmeticError(f"refined root {mpmath.nstr(v, 20)} left the "
                                  f"proved bracket [{self.lo}, {self.hi}]")
        return x

    def as_dict(self) -> dict:
        return {"lo": str(self.lo), "hi": str(self.hi),
                "sign_change_proved": True, "root_unique": self.monotone,
                "label": LABEL}


def certify_bracket(g: Callable[[arb], arb], lo, hi, *,
                    dg: Callable[[arb], arb] | None = None,
                    prec: int = 320) -> RationalBracket:
    """Prove that ``g`` changes sign on the rational interval ``[lo, hi]``.

    ``g`` (and ``dg``, its derivative) take and return Arb balls. Raises
    ``ArithmeticError`` when either certificate fails; never returns a bracket
    that is not proved."""
    lo_, hi_ = Fraction(lo), Fraction(hi)
    if not lo_ < hi_:
        raise ValueError(f"empty bracket [{lo_}, {hi_}]")
    old = ctx.prec
    ctx.prec = prec
    try:
        sa, sb = _sign(g(q_arb(lo_))), _sign(g(q_arb(hi_)))
        if sa == 0 or sb == 0 or sa == sb:
            raise ArithmeticError(f"no proved sign change on [{lo_}, {hi_}] "
                                  f"(signs {sa}, {sb})")
        mono = False
        if dg is not None:
            # g' on the whole interval, as a union of sub-interval balls: split
            # a piece in two while its ball still contains 0 (Arb over-encloses
            # on a wide ball), and require one common nonzero sign throughout.
            pieces, signs = [(lo_, hi_)], set()
            for _ in range(4096):
                if not pieces:
                    break
                a, b = pieces.pop()
                sg = _sign(dg(q_arb(a).union(q_arb(b))))
                if sg:
                    signs.add(sg)
                elif b - a > (hi_ - lo_) / 2 ** 20:
                    m = (a + b) / 2
                    pieces += [(a, m), (m, b)]
                else:
                    signs.add(0)
            if pieces or 0 in signs or len(signs) != 1:
                raise ArithmeticError(f"g' not proved nonzero on [{lo_}, {hi_}]")
            mono = True
        return RationalBracket(lo_, hi_, sa, mono)
    finally:
        ctx.prec = old


def h3_ball_radius_bracket(V) -> RationalBracket:
    """Bracket for the radius R of a geodesic ball of volume ``V`` in H^3.

    ``pi (sinh 2R - 2R) = V`` is transcendental in R. The left side is 0 at
    R = 0 and strictly increasing (its derivative is ``2 pi (cosh 2R - 1)``,
    proved positive on the bracket), so the root is unique; the bracket is
    ``[1/1000, 2^k]`` with the least k >= 1 at which the sign change is proved.
    """
    Va = mp_arb(V)

    def g(R):
        return arb.pi() * ((2 * R).sinh() - 2 * R) - Va

    def dg(R):
        return 2 * arb.pi() * ((2 * R).cosh() - 1)

    hi = Fraction(2)
    old = ctx.prec
    ctx.prec = 320
    try:
        for _ in range(64):
            if g(q_arb(hi)) > 0:
                break
            hi *= 2
    finally:
        ctx.prec = old
    return certify_bracket(g, Fraction(1, 1000), hi, dg=dg)


def _self_test() -> int:
    # sqrt(2) is the root of x^2 - 2 on [1, 2]: sign change and g' = 2x > 0.
    br = certify_bracket(lambda x: x * x - 2, 1, 2, dg=lambda x: 2 * x)
    with mpmath.workdps(30):
        br.require(mpmath.sqrt(2))
        try:
            br.require(mpmath.mpf(3))
        except ArithmeticError:
            pass
        else:
            return 1
    try:
        certify_bracket(lambda x: x * x - 2, 2, 3)
    except ArithmeticError:
        return 0
    return 1


if __name__ == "__main__":
    raise SystemExit(_self_test())
