"""Basis exponent for the certified H2+ chain (C1-C5.4).

exponent(R) returns a positive rational a ~ p(R) = R*sqrt(-E_el/2) from the
separated-atoms estimate E_el ~ -1/2 - 1/R.  It only chooses the trial basis:
every certified bound holds for any a > 0, so this is a design choice, not a
step in any proof.  Exact rationals throughout (fixed 30 Newton steps, rounded
to 1/100); no floats, no root-finding tolerance.
"""
from __future__ import annotations

from fractions import Fraction as F


def exponent(R):
    """Basis exponent a ~ p(R) from the separated-atoms estimate E_el ~ -1/2 - 1/R (any a > 0 is valid)."""
    x = (F(1, 2) + 1 / F(R)) / 2 * F(R) ** 2
    a = F(1)
    for _ in range(30):                       # rational Newton iterate, fixed step count
        a = (a + x / a) / 2
        a = F(round(a * 100), 100)
    return a
