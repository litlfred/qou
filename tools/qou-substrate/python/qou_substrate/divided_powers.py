"""Exact Divided-Power & Dyadic-Todd Integer Recurrences (`qou-ifwe`, `qou-a2ea`, `qou-vipn`).

Implements the zero-denominator `[CommRing R]` / `ℤ` recurrences formally proved in:
  - `MathlibExt/RingTheory/DividedPowers/ExpLog.lean` (`moment_cumulant_ode`, `todd_mul_oneSubExpNeg`)
  - `QOU/LiftingDescent/GmFormalExp.lean` (`gmExpDP`, `gmExp_C_mul_X_eq_dpow_exp`)
  - `QOU/Nuclear/ToddDilogExpansion.lean` (`bernoulli'_isToddSeq`, `dyadicToddInt`,
    `dyadicToddInt_eq_dyadicCayleyKummer_bernoulli'`, `bernoulli'_eq_dyadicToddInt_div`)

Key computational advantage:
  1. `dyadic_todd_int_table(max_n)` computes `d_n = 2^n (2^n - 1) B'_n` in pure `int` arithmetic
     with ZERO rational divisions or GCDs inside the recurrence loop:
         d_0 = 0,
         d_{m+1} = [m == 0] + sum_{i=0}^m C(m+1, i) (-2)^{m - i} d_i   in Z.
     `bernoulli_prime_table` and `bernoulli_minus_table` then recover exact `Fraction` Bernoulli
     numbers via a single final ratio `Fraction(d_n, (2^n) * (2^n - 1))` per `n >= 1` (and `0`
     directly for odd `n >= 3`).
  2. `hurwitz_moments_from_cumulants(kappa)` computes exact Hurwitz moments in `Z` (`R`) via
     binomial convolution without `1/n!` EGF denominators.
  3. `todd_dp_eval_mp(t, order)` evaluates `t / (1 - exp(-t)) = sum_{n>=0} B'_n t^[n]` in `mpmath`
     at arbitrary precision with zero small-`t` subtractive cancellation.

Discipline: ZERO binary64 `float` operations anywhere in this module.
"""

from __future__ import annotations

import math
from fractions import Fraction
from typing import Sequence

import mpmath as mp


def dyadic_todd_int_table(max_n: int) -> list[int]:
    """Compute `d_n = 2^n (2^n - 1) B'_n` (`0 <= n <= max_n`) via Lean's pure-`Z` `dyadicToddInt`."""
    if max_n < 0:
        return []
    d = [0] * (max_n + 1)
    for m in range(max_n):
        acc = 1 if m == 0 else 0
        for i in range(m + 1):
            di = d[i]
            if di != 0:
                acc += math.comb(m + 1, i) * ((-2) ** (m - i)) * di
        d[m + 1] = acc
    return d


def bernoulli_prime_table(max_n: int) -> list[Fraction]:
    """Exact `B'_0 .. B'_{max_n}` (`B'_1 = +1/2`) from `dyadic_todd_int_table` (`1` division per `n`)."""
    if max_n < 0:
        return []
    d = dyadic_todd_int_table(max_n)
    out = [Fraction(1, 1)]
    for n in range(1, max_n + 1):
        dn = d[n]
        if dn == 0:
            out.append(Fraction(0, 1))
        else:
            p2 = 1 << n
            out.append(Fraction(dn, p2 * (p2 - 1)))
    return out


def bernoulli_minus_table(max_n: int) -> list[Fraction]:
    """Exact classical `B_0 .. B_{max_n}` (`B_1 = -1/2`, `B_n = (-1)^n B'_n`)."""
    bp = bernoulli_prime_table(max_n)
    if len(bp) >= 2:
        bp[1] = -bp[1]
    return bp


def hurwitz_moments_from_cumulants(kappa: Sequence[int]) -> list[int]:
    """Exact integer Hurwitz moment-cumulant recursion (`moment_cumulant_ode`, `mu_0 = 1`).

    Given divided-power cumulants `[kappa_0, kappa_1, ..., kappa_N]` (`kappa_0 = 0`), returns
    `[mu_0, mu_1, ..., mu_N]` solving `mu_{n+1} = sum_{i=0}^n C(n, i) kappa_{i+1} mu_{n-i}` in `Z`.
    """
    if not kappa:
        return []
    n_max = len(kappa) - 1
    mu = [0] * (n_max + 1)
    mu[0] = 1
    for n in range(n_max):
        mu[n + 1] = sum(
            math.comb(n, i) * kappa[i + 1] * mu[n - i] for i in range(n + 1)
        )
    return mu


def todd_dp_eval_mp(t: "mp.mpf", order: int = 36) -> "mp.mpf":
    """Evaluate `Todd(t) = t / (1 - exp(-t))` via divided-power basis `gamma_n(t) = t^n / n!`."""
    bp = bernoulli_prime_table(order)
    total = mp.mpf(0)
    gamma_n = mp.mpf(1)  # gamma_0(t) = 1
    for n in range(order + 1):
        if bp[n].numerator != 0:
            coeff = mp.mpf(bp[n].numerator) / mp.mpf(bp[n].denominator)
            total += coeff * gamma_n
        gamma_n = (gamma_n * t) / mp.mpf(n + 1)  # gamma_{n+1}(t) = (t / (n+1)) * gamma_n(t)
    return total


# The public API of this module: what `from qou_substrate.divided_powers import *`
# exports and what the API pages document. Names that start with an
# underscore are private. tests/test_public_api.py checks this list.
__all__ = [
    "dyadic_todd_int_table",
    "bernoulli_prime_table",
    "bernoulli_minus_table",
    "hurwitz_moments_from_cumulants",
    "todd_dp_eval_mp",
]
