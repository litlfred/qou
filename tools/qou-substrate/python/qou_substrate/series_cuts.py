"""Exact remainders for truncated series: a partial sum plus a proved rational bound.

Bean qou-sdx9 (milestone qou-sdx0, ratchet ``scripts/nonexact-compute-audit.py``). A series
cut at a fixed order gives a float with an unknown error. Each helper here returns a
:class:`Cut`, a rational interval ``[lo, hi]`` that provably contains the value, computed in
exact rational arithmetic (``fractions.Fraction``). The remainder of each family is a Lean
theorem, named on the helper.

Families
--------
* Hasse / Knopp series for ``η(s) = (1 − 2^{1−s}) ζ(s)`` at an integer ``s ≥ 1``:
  ``S_N ≤ η(s) ≤ S_N + 2^{−N} D_N(s)``, with ``D_N`` the next forward difference
  (``QOU.Transcendental.Zeta.HasseGeometricCut.hasse_cut``, ``eta_eq_tsum``). Geometric in ``N``.
* Mass-tower observation law ``Σ_r (1 − ρ) ρʳ c_r`` with ``|c_r| ≤ B``: the part beyond depth
  ``N`` is at most ``ρᴺ B`` (``QOU.MassTheory.MTower.RenewalTail.obs_tail_le'``), and the slot
  ``h Σ_m F(x qi^{2m+1})`` with ``|F(y)| ≤ K|y|``: at most ``|h| K |x| qi^{2N+1}/(1 − qi²)``
  (``RenewalTail.slot_tail_le``).
* Euler's q-exponential ``E_q(w) = Σ_k (−1)ᵏ q^{k(k−1)/2} wᵏ/(q;q)_k = (w; q)_∞`` at rational
  ``0 < q < 1`` and any rational ``w``: past a halving index ``N₀`` (``q^{N₀}|w| ≤ (1 − q)/2``)
  the tail after ``n`` terms is at most ``eRate`` (``QOU.Core.QExpEulerStep.eulerStepAll``).

No float, no ``mp.dps``, no measured value.
"""

from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
from math import comb
from typing import Callable, Iterable, Sequence, Tuple, Union

__all__ = [
    "Cut",
    "hasse_difference",
    "hasse_eta_cut",
    "hasse_zeta_cut",
    "hasse_eta_cut_to",
    "renewal_cut",
    "slot_cut",
    "euler_coeff",
    "euler_halving_index",
    "euler_rate",
    "euler_qexp_cut",
    "euler_qexp_cut_to",
    "euler_qexp_ball",
    "euler_qexp_value",
]

Rational = Union[int, Fraction]


@dataclass(frozen=True)
class Cut:
    """A rational interval ``[lo, hi]`` that provably contains a real value."""

    lo: Fraction
    hi: Fraction

    def __post_init__(self) -> None:
        if self.lo > self.hi:
            raise ValueError(f"empty cut [{self.lo}, {self.hi}]")

    @classmethod
    def ball(cls, centre: Rational, radius: Rational) -> "Cut":
        c, r = Fraction(centre), Fraction(radius)
        if r < 0:
            raise ValueError("negative radius")
        return cls(c - r, c + r)

    @property
    def width(self) -> Fraction:
        return self.hi - self.lo

    @property
    def mid(self) -> Fraction:
        return (self.lo + self.hi) / 2

    def __contains__(self, x: Rational) -> bool:
        return self.lo <= Fraction(x) <= self.hi

    def scale(self, c: Rational) -> "Cut":
        c = Fraction(c)
        a, b = c * self.lo, c * self.hi
        return Cut(min(a, b), max(a, b))


# --- Hasse / Knopp series ---------------------------------------------------------------


def hasse_difference(s: int, n: int) -> Fraction:
    """``D_n(s) = Σ_{i≤n} (−1)^i C(n,i) (i+1)^{−s}``, exact, for an integer ``s ≥ 0``."""
    if s < 0:
        raise ValueError("integer s >= 0 only")
    return sum((Fraction((-1) ** i * comb(n, i), (i + 1) ** s) for i in range(n + 1)),
               Fraction(0))


def hasse_eta_cut(s: int, N: int) -> Cut:
    """``η(s) = (1 − 2^{1−s}) ζ(s)`` (``log 2`` at ``s = 1``) on the cut
    ``[S_N, S_N + 2^{−N} D_N(s)]``, integer ``s ≥ 1``.

    Lean: ``QOU.Transcendental.Zeta.HasseGeometricCut.hasse_cut`` and ``eta_eq_tsum``.
    """
    if s < 1 or N < 0:
        raise ValueError("integer s >= 1 and N >= 0 only")
    S = sum((Fraction(1, 2 ** (n + 1)) * hasse_difference(s, n) for n in range(N)), Fraction(0))
    return Cut(S, S + Fraction(1, 2 ** N) * hasse_difference(s, N))


def hasse_eta_cut_to(s: int, tol: Rational) -> Cut:
    """The Hasse cut for ``η(s)`` with width at most ``tol`` (``tol > 0``)."""
    tol = Fraction(tol)
    if tol <= 0:
        raise ValueError("tol > 0")
    S, N = Fraction(0), 0
    while True:
        DN = hasse_difference(s, N)
        w = Fraction(1, 2 ** N) * DN
        if w <= tol:
            return Cut(S, S + w)
        S += Fraction(1, 2 ** (N + 1)) * DN
        N += 1


def hasse_zeta_cut(s: int, N: int) -> Cut:
    """``ζ(s) = η(s)/(1 − 2^{1−s})`` for an integer ``s ≥ 2`` (the factor is a positive rational)."""
    if s < 2:
        raise ValueError("integer s >= 2 only")
    return hasse_eta_cut(s, N).scale(1 / (1 - Fraction(1, 2 ** (s - 1))))


# --- Mass-tower renewal and slot sums ---------------------------------------------------


def renewal_cut(rho: Rational, c: Sequence[Rational], B: Rational) -> Cut:
    """``Σ_r (1 − ρ) ρʳ c_r`` from the first ``N = len(c)`` terms, ``0 ≤ ρ ≤ 1``, ``|c_r| ≤ B``
    for every ``r`` (the caller's proved bound, including the terms not given).

    Lean: ``QOU.MassTheory.MTower.RenewalTail.obs_tail_le'``.
    """
    rho, B = Fraction(rho), Fraction(B)
    if not 0 <= rho <= 1:
        raise ValueError("0 <= rho <= 1")
    S = Fraction(0)
    for r, cr in enumerate(c):
        cr = Fraction(cr)
        if abs(cr) > B:
            raise ValueError(f"|c_{r}| = {abs(cr)} exceeds the bound B = {B}")
        S += (1 - rho) * rho ** r * cr
    return Cut.ball(S, rho ** len(c) * B)


def slot_cut(h: Rational, qi: Rational, F: Callable[[Fraction], Rational], x: Rational, N: int,
             K: Rational) -> Cut:
    """The slot ``h Σ_m F(x qi^{2m+1})`` from its first ``N`` terms, ``0 ≤ qi < 1``, with the
    caller's proved bound ``|F(y)| ≤ K |y|`` on every argument the slot reaches.

    Lean: ``QOU.MassTheory.MTower.RenewalTail.slot_tail_le``.
    """
    h, qi, x, K = Fraction(h), Fraction(qi), Fraction(x), Fraction(K)
    if not 0 <= qi < 1:
        raise ValueError("0 <= qi < 1")
    S = h * sum((Fraction(F(x * qi ** (2 * m + 1))) for m in range(N)), Fraction(0))
    return Cut.ball(S, abs(h) * K * abs(x) * qi ** (2 * N + 1) / (1 - qi ** 2))


# --- Euler's q-exponential --------------------------------------------------------------


def euler_coeff(q: Rational, k: int) -> Fraction:
    """``c_k = (−1)ᵏ q^{k(k−1)/2}/(q;q)_k`` (``QOU.Core.QExpEulerStep.eulerCoeff``)."""
    q = Fraction(q)
    den = Fraction(1)
    for j in range(1, k + 1):
        den *= 1 - q ** j
    return (-1) ** k * q ** (k * (k - 1) // 2) / den


def euler_halving_index(q: Rational, w: Rational) -> int:
    """The least ``N`` with ``q^N |w| ≤ (1 − q)/2`` (``exists_halving_index``)."""
    q, w = Fraction(q), Fraction(w)
    if not 0 < q < 1:
        raise ValueError("0 < q < 1")
    N = 0
    while q ** N * abs(w) > (1 - q) / 2:
        N += 1
    return N


def _eabs(q: Fraction, w: Fraction, k: int) -> Fraction:
    return abs(euler_coeff(q, k) * w ** k)


def euler_rate(q: Rational, w: Rational, N0: int, n: int) -> Fraction:
    """``eRate q w N₀ n = Σ_{n≤k<N₀} |c_k wᵏ| + 2 |c_{max(n,N₀)} w^{max(n,N₀)}|``."""
    q, w = Fraction(q), Fraction(w)
    return (sum((_eabs(q, w, k) for k in range(n, N0)), Fraction(0))
            + 2 * _eabs(q, w, max(n, N0)))


def euler_qexp_cut(q: Rational, w: Rational, n: int) -> Cut:
    """``E_q(w) = (w; q)_∞`` from ``n`` terms of Euler's series, rational ``0 < q < 1``, any
    rational ``w``.

    Lean: ``QOU.Core.QExpEulerStep.eulerStepAll`` (field ``tail``).
    """
    q, w = Fraction(q), Fraction(w)
    N0 = euler_halving_index(q, w)
    S = sum((euler_coeff(q, k) * w ** k for k in range(n)), Fraction(0))
    return Cut.ball(S, euler_rate(q, w, N0, n))


def euler_qexp_cut_to(q: Rational, w: Rational, tol: Rational) -> Cut:
    """The Euler cut with radius at most ``tol`` (``tol > 0``)."""
    q, w, tol = Fraction(q), Fraction(w), Fraction(tol)
    if tol <= 0:
        raise ValueError("tol > 0")
    N0 = euler_halving_index(q, w)
    n = N0
    while 2 * _eabs(q, w, n) > tol:
        n += 1
    return euler_qexp_cut(q, w, n)


# --- Ball form, for an ``mpf`` argument (a binary rational read exactly) ----------------


def euler_qexp_ball(q, w, dps: int):
    """``E_q(w) = (w; q)_∞`` as an Arb ball with a proved radius, relative width below
    ``10^{-(dps+5)}``. ``q``, ``w`` may be ``int``, ``Fraction``, ``fmpq`` or ``mpf`` (read
    without loss). The partial sum is a ball; the tail after ``n ≥ N₀`` terms is at most
    ``2 |c_n wⁿ|`` (``QOU.Core.QExpEulerStep.eulerStepAll``, ``eRate`` with ``n ≥ N₀``), added
    to the radius.
    """
    from flint import arb, fmpq

    from .exact import _certified, to_fraction

    qF, wF = to_fraction(q), to_fraction(w)
    N0 = euler_halving_index(qF, wF)
    qb_exact = fmpq(qF.numerator, qF.denominator)
    wb_exact = fmpq(wF.numerator, wF.denominator)

    def build():
        qb, wb = arb(qb_exact), arb(wb_exact)
        tol = arb(10) ** (-(dps + 8))       # relative to the partial sum
        floor = arb(10) ** (-(4 * dps + 8))  # absolute, for a value at or near 0 (w = q^{-s})
        S, t, qk, k = arb(0), arb(1), arb(1), 0  # t = c_k w^k, qk = q^k
        while True:
            r = (2 * abs(t)).upper()
            if k >= N0 and (r <= (tol * abs(S)).lower() or r <= floor.lower()):
                return S + arb(0, r)
            S += t
            t = t * (-qk * wb) / (1 - qk * qb)
            qk *= qb
            k += 1

    return _certified(build, dps)


def euler_qexp_value(q, w, dps: int):
    """``(w; q)_∞`` as an ``mpf`` with ``dps`` certified digits (:func:`euler_qexp_ball`)."""
    from .exact import ball_to_mpf

    return ball_to_mpf(euler_qexp_ball(q, w, dps), dps)
