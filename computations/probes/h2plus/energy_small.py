#!/usr/bin/env python3
"""Proved lower bound on the H2+ ground-state electronic energy at small R (issue 16411).

E = -2 p*^2 / R^2, where p* is the root of f(p) = mu_xi(p) + mu_eta(p) (top eigenvalues of the
separated problems; f strictly decreasing, certified_separated docstring). f(p_hi) < 0 proves p* < p_hi:
it suffices that mu_eta(p_hi) < m (angular Schur certificate, certified_separated.top_below) and
mu_xi(p_hi) < -m (no radial eigenvalue above -m: validated_radial.count_above == 0). Then
E(R) >= -2 p_hi^2 / R^2, and E is increasing in R (Lieb-Simon), so E >= that bound on [R, inf).
"""
from __future__ import annotations

import sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certified_separated as CS  # noqa: E402
import validated_radial as VR  # noqa: E402
from certify_c5_expect import sqrt_up  # noqa: E402


def f_negative(R, p, N_ang=12):
    Ma, Ga, Ka, ca = CS.angular(p, N_ang)
    test = lambda y: CS.top_below(Ma, Ga, Ka, ca, y)  # noqa: E731
    m = CS._halve_upper(test, F(-400), F(400), 60)
    if not test(m):
        return False
    return VR.count_above(R, p, -m) == 0


def e_lower(R, E_guess, slack=F(1, 200)):
    """Proved E(R) >= returned value; E_guess is a lower estimate of E (e.g. an upper bound minus a bit)."""
    R = F(R)
    E_try = F(E_guess) - slack
    for _ in range(100):
        # p with -2 p^2 / R^2 = E_try, rounded up
        x = -E_try * R * R / 2
        s = sqrt_up(x)
        p = F(-((-s.numerator * 10 ** 12) // s.denominator), 10 ** 12)
        assert p * p >= x
        if f_negative(R, p):
            return -2 * p * p / (R * R)
        E_try -= slack
    return None
