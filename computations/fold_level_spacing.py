#!/usr/bin/env python3
"""Fold-level layer index L(A) and spacing families a(A) for the Pauli ladder (mpmath only).

The tetrahedral fold has closures C(n) = 2 n (n+1) (n+2)/3 = 4, 16, 40, 80, 140
(QOU.Nuclear.FoldLevelLadder.three_mul_foldClosure). L(A) is the real root of 3 A = 2 L (L+1)(L+2),
so L(C(n)) = n. The ladder spacing is written d(A) = 8 a(A)/A, a(A) the asymmetry coefficient
(production: a = a_kin = eps_F/3, flat). A family only supplies a(A); nothing here is fitted.
"""
from __future__ import annotations

from mpmath import acosh, cosh, mp, mpf, sqrt


def fold_L(a: int | mpf) -> mpf:
    """Continuous layer index: 2 L (L+1)(L+2) = 3 A, L > 0, in closed form.

    With y = L + 1 the equation is y^3 - y = 3A/2; y = (2/sqrt 3) cosh t gives cosh 3t = 9 sqrt3 A / 4
    (valid for A >= 1, where the argument exceeds 1), so L = (2/sqrt 3) cosh(acosh(9 sqrt3 A/4)/3) - 1.
    """
    a = mpf(a)
    return 2 / sqrt(3) * cosh(acosh(9 * sqrt(3) * a / 4) / 3) - 1


def fold_layer_index(a: int) -> int:
    """Discrete layer n(A): smallest n with closure C(n) >= A (production layer of the A-th site)."""
    n = 1
    while 2 * n * (n + 1) * (n + 2) < 3 * a:
        n += 1
    return n


# ---- coefficient families a(A) (MeV) ------------------------------------------------------------
def a_radius(a: int, a_kin: mpf) -> mpf:
    """Radius law: omega (L+2) = const, flat a = a_kin (production, FermiSpacing)."""
    return a_kin


def a_fixed(a: int, omega: mpf) -> mpf:
    """Fixed layer spacing omega: A d = (2/3)(L+2) omega, a = A d/8 = (L+2) omega / 12."""
    return (fold_L(a) + 2) * omega / 12


def a_mixed(a: int, a_kin: mpf, omega_s: mpf) -> mpf:
    """Radius-law bulk plus a fixed isospin spacing omega_s."""
    return a_kin + (fold_L(a) + 2) * omega_s / 12


def a_surface_degenerate(a: int, a_inf: mpf) -> mpf:
    """Saturating: the outer layer (fraction 3/(L+2) of the sites) is degenerate and carries no ladder."""
    return a_inf * (1 - 3 / (fold_L(a) + 2))
