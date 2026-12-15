"""Exact two-centre (H2+) clamped-nuclei energy, 1s sigma_g, by continued fractions.

Prolate spheroidal separation, p^2 = -E_el R^2/2:
  ((xi^2-1)X')' + (-A + 2R xi - p^2 xi^2) X = 0          (radial)
  ((1-eta^2)Y')' + (A + p^2 eta^2) Y = 0                  (angular)
Radial: Jaffe X = (xi+1)^s e^{-p xi} sum g_n x^n, x = (xi-1)/(xi+1), s = R/p - 1:
  (n+1)^2 g_{n+1} + [C0 - 2n^2 - (4p - 2s)n] g_n + (n-1-s)^2 g_{n-1} = 0,
  C0 = -A - p^2 + 2ps + s   (derived symbolically in this probe's audit doc).
Angular: Y = sum_{l even} f_l P_l(eta), eta^2 P_l = a_l P_{l+2} + b_l P_l + c_l P_{l-2}.
Literature: Jaffe 1934; Bates, Ledsham, Stewart 1953; Leaver 1986.
"""
from __future__ import annotations

import mpmath as mp


def _cf(alpha, beta, gamma, depth):
    """beta(0) - alpha(0) gamma(1) / (beta(1) - alpha(1) gamma(2) / (...)), evaluated bottom-up."""
    t = mp.mpf(0)
    for n in range(depth, 0, -1):
        t = alpha(n - 1) * gamma(n) / (beta(n) - t)
    return beta(0) - t


def radial_cf(R, p, A, depth):
    s = R / p - 1
    c0 = -A - p**2 + 2 * p * s + s
    return _cf(lambda n: (n + 1) ** 2,
               lambda n: c0 - 2 * n**2 - (4 * p - 2 * s) * n,
               lambda n: (n - 1 - s) ** 2, depth)


def _abc(l):
    l = mp.mpf(l)
    a = (l + 1) * (l + 2) / ((2 * l + 1) * (2 * l + 3))
    b = (l + 1) ** 2 / ((2 * l + 1) * (2 * l + 3)) + (l**2 / ((2 * l + 1) * (2 * l - 1)) if l > 0 else 0)
    c = l * (l - 1) / ((2 * l + 1) * (2 * l - 1)) if l > 1 else mp.mpf(0)
    return a, b, c


def angular_cf(p, A, depth):
    p2 = p**2
    # index j <-> l = 2j; coefficient of f_{j+1}: p^2 c_{l+2}; of f_j: A - l(l+1) + p^2 b_l; of f_{j-1}: p^2 a_{l-2}
    return _cf(lambda j: p2 * _abc(2 * j + 2)[2],
               lambda j: A - (2 * j) * (2 * j + 1) + p2 * _abc(2 * j)[1],
               lambda j: p2 * _abc(2 * j - 2)[0], depth)


def separation_constant(p, depth, A0):
    return mp.findroot(lambda A: angular_cf(p, A, depth), A0)


def electronic(R, p0, A0, depth=200):
    """Return (p, A, E_el) for the 1s sigma_g state at internuclear distance R."""
    R = mp.mpf(R)
    state = {"A": mp.mpf(A0)}

    def f(p):
        state["A"] = separation_constant(p, depth, state["A"])
        return radial_cf(R, p, state["A"], depth)

    p = mp.findroot(f, mp.mpf(p0))
    A = separation_constant(p, depth, state["A"])
    return p, A, -2 * p**2 / R**2


def U(R, p0, A0, depth=200):
    p, A, e = electronic(R, p0, A0, depth)
    return e + 1 / mp.mpf(R), p, A
