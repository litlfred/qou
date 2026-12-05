"""The mass-tower slot uses divided powers throughout (owner ruling 2026-12-04).

`slot_f_commring_mpf(x) = h ln E(x)`, `E(x) = sum_n x^n p^{n^2} / (p^2; p^2)_n`, `p = 1/q`,
must equal the defining slot sum `h sum_{m>=0} ln(1 + x p^{2m+1})` to working precision for
every `x`, on both sides of the old `|x| = 1/q` crossover. Lean:
`QOU.MTower.ColourFidelity.formalSlotLogSum_logDeriv`.
"""

from __future__ import annotations

import mpmath as mp
import pytest

from qou_substrate.divided_power import slot_e_minus_one_mpf, slot_f_commring_mpf


def _slot_product_log(x, q):
    p = 1 / q
    t = x * p
    tot = mp.mpf(0)
    while True:
        term = mp.log1p(t)
        tot += term
        if abs(term) < mp.mpf(10) ** -(mp.mp.dps + 5):
            return (q - p) * tot
        t *= p * p


@pytest.mark.parametrize("x", ["1e-12", "0.1", "0.5", "0.9", "1", "1.2", "10", "1000", "-0.5"])
def test_slot_matches_defining_sum(x):
    with mp.workdps(60):
        q = mp.mpf("1.1099785827513808076")  # any q > 1; this is only a test point
        x = mp.mpf(x)
        a = slot_f_commring_mpf(x, q)
        b = _slot_product_log(x, q)
        assert abs(a - b) <= mp.mpf(10) ** -55 * abs(b) + mp.mpf(10) ** -62


def test_divided_power_coefficients_are_euler():
    # (prod_{i=1..n} (1 - p^{2i})) e_n = p^{n^2}: read e_n off E(x) - 1 at small x is awkward,
    # so check the Euler product identity E(x) = prod (1 + x p^{2m+1}) directly.
    with mp.workdps(50):
        q = mp.mpf(3) / 2
        p = 1 / q
        x = mp.mpf("2.5")
        prod = mp.nprod(lambda m: 1 + x * p ** (2 * m + 1), [0, mp.inf])
        assert abs(1 + slot_e_minus_one_mpf(x, p) - prod) < mp.mpf(10) ** -40


def test_zero_of_E_rejected():
    with mp.workdps(30):
        q = mp.mpf(2)
        with pytest.raises(ValueError):
            slot_f_commring_mpf(-q, q)
