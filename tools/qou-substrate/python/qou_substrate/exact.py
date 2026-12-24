"""Exact substrate core: q₀ as an exact cut, rational functions of q evaluated exactly.

Owner, 2026-12-04 18:59Z: "strangle on non0exact is not just saddles, all comptue"
(milestone qou-sdx0, ratchet ``scripts/nonexact-compute-audit.py``).

What "exact" means here
-----------------------
Every quantity the substrate layer hands out is one of

* an element of ``Q(q)`` (a quotient of two polynomials with integer
  coefficients), kept as such and evaluated by exact rational arithmetic
  when ``q`` is a rational (every ``mpf`` is a binary rational, so an
  ``mpf`` argument is converted to ``Fraction`` without loss);
* a **closed-form cut**: a real number given by an exact definition
  together with a rational ball ``[m ± r]`` that provably contains it,
  computed with Arb ball arithmetic (python-flint).  Arb's radius is a
  proved bound, not an estimate, so the published digits are certified.

There is no float, no ``mp.dps`` side effect and no root found by an
uncertified iteration.  The only empirical input is the CODATA ratio
``m_p/m_e``, read as the exact decimal rational the NIST table prints.

q₀ (proton pin, unchanged definition)
-------------------------------------
q₀ is the root in ``(1, 6/5)`` of the proton substrate identity

    m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·|tr_M(β_Bor, q)|·[3]_q!/q³ − 12,

with ``ℏ_q = 1 − 1/q``, ``h = q − 1/q`` and
``|tr_M(β_Bor)| = (4 + h² − 3h⁴ − h⁶)/(h² + 4)`` (positive on the
interval).  Clearing denominators gives

    G(q) = 2·Vol(4₁)·A(q) − (m_p/m_e + 12)·B(q) = 0,   A, B ∈ Z[q],

so q₀ is the unique zero of ``G`` in an isolating interval: an algebraic
function of the two numbers ``Vol(4₁) = 2·Cl₂(π/3)`` and ``m_p/m_e``.
:func:`q0_ball` certifies the zero with the interval Newton operator
``N(X) = m − G(m)/G'(X)``: when ``N(X) ⊂ X`` the zero exists, is unique
in ``X`` and lies in ``N(X)`` (Moore 1966).  Each step is a proof, so the
returned ball is a cut with a proved remainder.

This changes no master parameter: the defining equation, the anchor and
the inputs are those of :func:`qou_substrate.constants.q_at`; only the
arithmetic is exact.  ``tests/test_exact_core.py`` checks the digits
against the previous mpmath solve.
"""

from __future__ import annotations

import math
from fractions import Fraction
from functools import lru_cache
from typing import Callable, Optional, Sequence, Tuple, Union

from flint import acb, arb, ctx, fmpq, fmpq_poly

from ._constants_f64 import MASS_RATIO_MU_E_STR, MASS_RATIO_P_E_STR, _SHADOW_DERIVED_WE

__all__ = [
    "RationalFunction",
    "q_poly",
    "vol_4_1_ball",
    "q0_ball",
    "q0_two_term_ball",
    "q_muon_ball",
    "ball_to_mpf",
    "to_fraction",
    "eval_exact",
    "PROTON_RESIDUAL",
    "PROTON_RESIDUAL_TWO_TERM",
    "certified_poly_root",
]

_LOG2_10 = math.log2(10)
_GUARD_BITS = 64

Number = Union[int, Fraction, "fmpq"]


# ─────────────────────────────────────────────────────────────────────
# Q(q): quotients of rational polynomials, kept exact
# ─────────────────────────────────────────────────────────────────────

class RationalFunction:
    """An element ``num(q)/den(q)`` of ``Q(q)`` with ``num, den ∈ Q[q]``.

    Only ring operations are provided, so every value built from these
    is exact.  ``q**-1`` is ``RationalFunction(1, q)``.
    """

    __slots__ = ("num", "den")

    def __init__(self, num, den=None):
        self.num = num if isinstance(num, fmpq_poly) else fmpq_poly([_q(num)])
        if den is None:
            self.den = fmpq_poly([1])
        else:
            self.den = den if isinstance(den, fmpq_poly) else fmpq_poly([_q(den)])
        if self.den == 0:
            raise ZeroDivisionError("denominator is the zero polynomial")
        g = self.num.gcd(self.den)
        if g.degree() > 0:
            self.num, self.den = self.num / g, self.den / g

    @staticmethod
    def _lift(x) -> "RationalFunction":
        return x if isinstance(x, RationalFunction) else RationalFunction(x)

    def __add__(self, o):
        o = self._lift(o)
        return RationalFunction(self.num * o.den + o.num * self.den, self.den * o.den)

    __radd__ = __add__

    def __neg__(self):
        return RationalFunction(-self.num, self.den)

    def __sub__(self, o):
        return self + (-self._lift(o))

    def __rsub__(self, o):
        return self._lift(o) - self

    def __mul__(self, o):
        o = self._lift(o)
        return RationalFunction(self.num * o.num, self.den * o.den)

    __rmul__ = __mul__

    def __truediv__(self, o):
        o = self._lift(o)
        return RationalFunction(self.num * o.den, self.den * o.num)

    def __rtruediv__(self, o):
        return self._lift(o) / self

    def __pow__(self, n: int):
        if n < 0:
            return RationalFunction(self.den ** (-n), self.num ** (-n))
        return RationalFunction(self.num ** n, self.den ** n)

    # evaluation -------------------------------------------------------
    def at_fraction(self, x: Fraction) -> Fraction:
        """Exact value at a rational point (raises at a pole)."""
        fx = fmpq(x.numerator, x.denominator)
        d = self.den(fx)
        if d == 0:
            raise ZeroDivisionError(f"pole at q = {x}")
        v = self.num(fx) / d
        return Fraction(int(v.p), int(v.q))

    def at_ball(self, x: arb) -> arb:
        """Arb enclosure of the value on the ball ``x`` (caller sets prec)."""
        return _poly_ball(self.num, x) / _poly_ball(self.den, x)


def _q(x) -> fmpq:
    if isinstance(x, fmpq):
        return x
    if isinstance(x, Fraction):
        return fmpq(x.numerator, x.denominator)
    if isinstance(x, int):
        return fmpq(x)
    raise TypeError(f"exact coefficient expected, got {type(x).__name__}")


def _poly_ball(p: fmpq_poly, x: arb) -> arb:
    """Horner on a ball: a rigorous enclosure of p(x)."""
    coeffs = p.coeffs()
    acc = arb(0)
    for c in reversed(coeffs):
        acc = acc * x + arb(c)
    return acc


def q_poly() -> RationalFunction:
    """The indeterminate ``q`` as an element of ``Q(q)``."""
    return RationalFunction(fmpq_poly([0, 1]))


# ─────────────────────────────────────────────────────────────────────
# Precision handling: bits from requested digits, certified retry
# ─────────────────────────────────────────────────────────────────────

def _bits(dps: int) -> int:
    return int(math.ceil(dps * _LOG2_10)) + _GUARD_BITS


def _certified(build: Callable[[], arb], dps: int) -> arb:
    """Run ``build`` at increasing working precision until the ball's
    relative radius is below ``10^-(dps+5)``.  The radius is Arb's proved
    bound, so the loop stops on a certificate, not on a guess."""
    prec = _bits(dps)
    tol = arb(10) ** (-(dps + 5))
    for _ in range(8):
        with ctx.workprec(prec):
            b = build()
            if b.is_finite() and not b.contains(0):
                if b.rad() <= (abs(b) * tol).lower():
                    return b
            elif b.is_finite() and b.rad() <= tol.lower():
                return b
        prec *= 2
    raise ArithmeticError(f"could not certify {dps} digits (last ball {b})")


def ball_to_mpf(b: arb, dps: int):
    """Round the certified ball's midpoint to an ``mpf`` carrying ``dps``
    digits.  The midpoint is a binary rational, read exactly."""
    import mpmath as _mp

    man, exp = b.mid().man_exp()
    with _mp.workdps(dps):
        return _mp.mpf((int(man), int(exp)))


def to_fraction(x) -> Fraction:
    """Exact rational value of an ``int``, ``Fraction``, decimal ``str``,
    ``fmpq`` or ``mpf`` (an ``mpf`` is ``man·2^exp``, read without loss)."""
    if isinstance(x, Fraction):
        return x
    if isinstance(x, int):
        return Fraction(x)
    if isinstance(x, str):
        return Fraction(x)
    if isinstance(x, fmpq):
        return Fraction(int(x.p), int(x.q))
    try:
        import mpmath as _mp

        if isinstance(x, _mp.mpf):
            sign, m, e, _bc = x._mpf_
            # int(): mpmath on the gmpy2 backend hands back a gmpy2.mpz
            # mantissa, which fmpq refuses downstream (bean qou-1qsw).
            v = Fraction(int(m)) * (Fraction(2) ** int(e))
            return -v if sign else v
    except ImportError:
        pass
    raise TypeError(f"no exact rational value for {type(x).__name__}; floats are refused")


def eval_exact(f: RationalFunction, q, dps: int):
    """Evaluate ``f ∈ Q(q)`` at ``q`` and return an ``mpf`` of ``dps`` digits.

    * ``q is None`` → at the certified q₀ cut (:func:`q0_ball`).
    * otherwise ``q`` is read as an exact rational and ``f(q)`` is an exact
      rational; only the final rounding to ``dps`` digits is inexact.
    """
    import mpmath as _mp

    if q is None:
        b = _certified(lambda: f.at_ball(q0_ball(ctx.prec)), dps)
        return ball_to_mpf(b, dps)
    v = f.at_fraction(to_fraction(q))
    with _mp.workdps(dps):
        return _mp.mpf(v.numerator) / v.denominator


# ─────────────────────────────────────────────────────────────────────
# Transcendental inputs as cuts
# ─────────────────────────────────────────────────────────────────────

@lru_cache(maxsize=None)
def vol_4_1_ball(prec: int) -> arb:
    """Vol(4₁) = 2·Cl₂(π/3) = 2·Im Li₂(e^{iπ/3}), as an Arb ball at ``prec``
    bits (rigorous: Arb's polylogarithm carries a proved error bound)."""
    with ctx.workprec(prec):
        z = (acb.pi() * acb(0, 1) / 3).exp()
        return 2 * z.polylog(2).imag


def _ratio(s: str) -> fmpq:
    f = Fraction(s)
    return fmpq(f.numerator, f.denominator)


# ─────────────────────────────────────────────────────────────────────
# The proton identity as an exact element of Q(Vol)(q)
# ─────────────────────────────────────────────────────────────────────

def _identity_parts(extra: Optional[RationalFunction], shadow: bool
                    ) -> Tuple[RationalFunction, RationalFunction, RationalFunction]:
    """Return ``(S, C, W)`` with the identity's left side equal to
    ``(2·Vol·S + C)/W``: ``S`` is the Vol-coefficient, ``C`` the Vol-free
    part (−12, plus ``extra``, e.g. the connected term of a two-term
    comparison) and ``W`` the shadow-weight divisor (1 unless ``shadow``)."""
    q = q_poly()
    qi = 1 / q
    h = q - qi
    hbar_sq = (1 - qi) ** 2
    trM = (4 + h ** 2 - 3 * h ** 4 - h ** 6) / (h ** 2 + 4)
    qf3 = (q ** 2 + 1 + qi ** 2) * (q + qi)
    S = trM * qf3 / (q ** 3) / hbar_sq
    C = RationalFunction(-12)  # FITTED INPUT: the offset 12 (owner ruling 2026-12-04, bean qou-694w)
    if extra is not None:
        C = C + extra
    W = RationalFunction(1)
    if shadow:
        q2 = q * q
        W = 3 + 4 * q2 * (q2 - 1) / ((q2 * q2 + 1) * (q2 + 1))
    return S, C, W


def tr_conn_p_abs() -> RationalFunction:
    """|tr_bar_conn(p, V³)| = 2(q²−1)⁴(q⁴+q²+1)/(27q⁶) (Lean
    ``NucleonWeightSpaceTwoTerm.trace_QAdjp_borromeanV3``, 1/3 weighting)."""
    q2 = q_poly() ** 2
    return 2 * (q2 - 1) ** 4 * (q2 * q2 + q2 + 1) / (27 * q2 ** 3)


class _Residual:
    """``G(q) = 2·Vol·S(q) + C(q) − r·W(q)`` with S, C, W ∈ Q(q), r = m_p/m_e.
    Zero of ``G`` ⇔ the identity holds (W > 0 on the bracket)."""

    def __init__(self, extra: Optional[RationalFunction] = None, shadow: bool = False):
        self.S, self.C, self.W = _identity_parts(extra, shadow)

    def polys(self, r: fmpq):
        """Numerator of ``G`` over the common denominator: ``2·Vol·A − B``
        with ``A, B ∈ Q[q]`` (exact)."""
        S, C, W = self.S, self.C, self.W
        den = S.den * C.den * W.den
        A = S.num * C.den * W.den
        B = -(C.num * S.den * W.den) + r * W.num * S.den * C.den
        return A, B, den


PROTON_RESIDUAL = _Residual(shadow=_SHADOW_DERIVED_WE)
# q_proton_two_term_at's identity carries no shadow weight (as before).
PROTON_RESIDUAL_TWO_TERM = _Residual(extra=tr_conn_p_abs(), shadow=False)

# Isolating interval: (1, 6/5) contains q₀ ≈ 1.10998; the interval Newton
# step below proves existence and uniqueness of the zero inside it.
_BRACKET = (Fraction(21, 20), Fraction(23, 20))


def _has_real_root_in(p: fmpq_poly, a: Fraction, b: Fraction) -> bool:
    """Exact: does ``p`` vanish somewhere in ``[a, b]``?  Arb's certified
    complex root isolation of the integer-scaled polynomial."""
    if p.degree() <= 0:
        return False
    for z, _mult in p.complex_roots():
        if z.imag.contains(0) and arb(fmpq(a.numerator, a.denominator)) <= z.real.upper() \
                and z.real.lower() <= arb(fmpq(b.numerator, b.denominator)):
            return True
    return False


def _interval_newton(residual: _Residual, prec: int) -> arb:
    """Certified enclosure of the zero of ``residual`` in ``_BRACKET``.

    Works on the cleared numerator ``N(q) = 2·Vol·A(q) − B(q)`` (same
    zeros as G where the denominator is non-zero, which is checked).
    """
    r = _ratio(MASS_RATIO_P_E_STR)
    with ctx.workprec(prec + 32):
        vol = vol_4_1_ball(prec + 32)
        A, B, den = residual.polys(r)
        dA, dB = A.derivative(), B.derivative()

        def N(x):
            return 2 * vol * _poly_ball(A, x) - _poly_ball(B, x)

        def dN(x):
            return 2 * vol * _poly_ball(dA, x) - _poly_ball(dB, x)

        lo, hi = (arb(fmpq(b.numerator, b.denominator)) for b in _BRACKET)
        X = arb.union(lo, hi)
        if _has_real_root_in(den, *_BRACKET):
            raise ArithmeticError("denominator vanishes on the bracket")
        # |tr_M| = tr_M on the bracket: S has no zero or pole there and is
        # positive at its left end, so the absolute value in the identity
        # is the identity map (certified, not assumed).
        if _has_real_root_in(residual.S.num, *_BRACKET) or \
                not residual.S.at_fraction(_BRACKET[0]) > 0:
            raise ArithmeticError("|tr_M| changes sign on the bracket")
        target = arb(2) ** (-(prec + 8))
        for _ in range(200):
            m = X.mid()
            d = dN(X)
            if d.contains(0):
                # split: keep the half where the sign changes (certified signs)
                fl, fm = N(X.lower()), N(m)
                if (fl * fm) < 0:
                    X = arb.union(X.lower(), m)
                else:
                    X = arb.union(m, X.upper())
                continue
            NX = m - N(m) / d
            if not (NX.lower() >= X.lower() and NX.upper() <= X.upper()):
                # first contraction may overshoot: intersect and retry
                lo_ = max(NX.lower(), X.lower())
                hi_ = min(NX.upper(), X.upper())
                if lo_ > hi_:
                    raise ArithmeticError("no zero in the bracket")
                X = arb.union(lo_, hi_)
                continue
            X = NX  # contained: existence + uniqueness proved
            if X.rad() < target:
                return X
        raise ArithmeticError("interval Newton did not reach the target width")


@lru_cache(maxsize=None)
def q0_ball(prec: int) -> arb:
    """q₀ (proton pin) as a certified ball of radius < 2^-(prec+8)."""
    return _interval_newton(PROTON_RESIDUAL, prec)


@lru_cache(maxsize=None)
def q0_two_term_ball(prec: int) -> arb:
    """The two-term COMPARISON pin (never the default) as a certified ball."""
    return _interval_newton(PROTON_RESIDUAL_TWO_TERM, prec)


_RESIDUALS: dict = {}


def residual_ball(extra_key: str, prec: int) -> arb:
    """Certified zero of the identity with a named extra Vol-free term.
    ``extra_key`` ∈ {"adjacent-derived", "adjacent-Kp", "adjacent-plain"}
    (comparison pins of :func:`q_two_term_borromean_at`; shadow weight
    applied when ``QOU_Q0_SHADOW=derived_we``, as in that solver)."""
    key = (extra_key, prec)
    if key not in _RESIDUALS:
        q = q_poly()
        q2 = q * q
        w = {"adjacent-derived": 3 * q2 ** 2 / (q2 + 1) ** 3,
             "adjacent-Kp": q,
             "adjacent-plain": RationalFunction(1)}[extra_key]
        res = _Residual(extra=w * tr_conn_p_abs(), shadow=_SHADOW_DERIVED_WE)
        _RESIDUALS[key] = _interval_newton(res, prec)
    return _RESIDUALS[key]


@lru_cache(maxsize=None)
def q_muon_ball(prec: int) -> arb:
    """Muon cross-check pin, closed form q = 1/(1 − √(Vol(4₁)/(m_μ/m_e)))."""
    with ctx.workprec(prec + 32):
        vol = vol_4_1_ball(prec + 32)
        r = arb(_ratio(MASS_RATIO_MU_E_STR))
        return 1 / (1 - (vol / r).sqrt())


def certified_poly_root(coeffs: Sequence[arb], guess, delta) -> arb:
    """Certified simple real root of ``Σ coeffs[i]·x^i`` (ball coefficients,
    caller sets ``ctx.prec``) in ``X = [guess − delta, guess + delta]``.

    Interval Newton: ``N(X) = m − p(m)/p'(X)``; ``N(X) ⊂ X`` proves the root
    exists and is unique in X.  Iterates (each step a proof) until the ball
    stops shrinking.  Raises if X does not isolate a simple root."""
    dcoeffs = [i * c for i, c in enumerate(coeffs)][1:]

    def ev(cs, x):
        acc = arb(0)
        for c in reversed(cs):
            acc = acc * x + c
        return acc

    X = arb(guess).union(arb(guess) + arb(delta)).union(arb(guess) - arb(delta))
    proved = False
    for _ in range(400):
        d = ev(dcoeffs, X)
        if d.contains(0):
            raise ArithmeticError("derivative vanishes on X: root not isolated")
        m = arb(X.mid())
        NX = m - ev(coeffs, m) / d
        inside = bool(NX.lower() >= X.lower()) and bool(NX.upper() <= X.upper())
        if inside:
            proved = True
            if not (NX.rad() < X.rad() * 0.75):
                return NX
            X = NX
            continue
        if proved:
            return X
        lo_, hi_ = max(NX.lower(), X.lower()), min(NX.upper(), X.upper())
        if lo_ > hi_:
            raise ArithmeticError("no root in X")
        X = arb(lo_).union(arb(hi_))
    if proved:
        return X
    raise ArithmeticError("interval Newton did not converge")
