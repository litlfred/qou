#!/usr/bin/env python3
"""H2+ adiabatic (diagonal Born-Oppenheimer) correction and the corrected rovibrational levels.

Preregistration (committed first): docs/audits/diatomic/2026-12-15-h2plus-adiabatic-preregistration.md
Issue 14736. Exploratory (mpmath quadrature and eigen-solves); the certified chain will carry it later.

E_ad(R) = (1/2mu) [ <d_R psi|d_R psi> + <L^2>/R^2 ] + (1/8mu) <-Lap_r>, mu = M/2, M = m_p/m_e (CAL-2).
psi: Rayleigh-Ritz eigenvector in the James-Coolidge basis of certified_ritz.py (exact rational
matrices, solved here in mpmath). d_R at fixed r = d_R|_(xi,eta) + psi_xi xi_R + psi_eta eta_R,
  xi_R = -xi (xi^2-1)/(R (xi^2-eta^2)),  eta_R = -eta (1-eta^2)/(R (xi^2-eta^2));
d_theta (polar angle about the midpoint): xi_th = s eta/(xi^2-eta^2), eta_th = -s xi/(xi^2-eta^2),
  s = sqrt((xi^2-1)(1-eta^2)).
"""
from __future__ import annotations

import json
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(ROOT / "computations"))
from certified_ritz import matrices  # noqa: E402
from codata_2022_source import MASS_RATIO_P_E  # noqa: E402

mp.mp.dps = 20
M = MASS_RATIO_P_E
MU = M / 2
I_, J_ = 8, 4
DELTA = F(1, 10 ** 4)


def to_mp(A):
    return mp.matrix([[mp.mpf(x.numerator) / x.denominator for x in row] for row in A])


def ritz_state(R, a):
    H, S = matrices(R, a, I_, J_)
    Hm, Sm = to_mp(H), to_mp(S)
    L = mp.cholesky(Sm)
    Li = mp.inverse(L)
    A = Li * Hm * Li.T
    A = (A + A.T) / 2
    E, Q = mp.eigsy(A)
    k = min(range(len(E)), key=lambda i: E[i])
    c = Li.T * Q[:, k]
    a_mp = mp.mpf(a.numerator) / a.denominator
    c = c / mp.sqrt(mp.pi * mp.exp(-2 * a_mp))       # true normalisation (see certified_ritz)
    idx = [(i, j) for i in range(I_ + 1) for j in range(J_ + 1)]
    if sum(c[n] * mp.mpf(1.5) ** i for n, (i, j) in enumerate(idx)) < 0:
        c = -c
    T = (c.T * to_mp(_kin(R, a)) * c)[0] if False else None
    return E[k], c, idx, a_mp


def _kin(R, a):
    raise NotImplementedError


def psi_and_partials(c, idx, a, xi, eta):
    ex = mp.exp(-a * xi)
    v = dx = de = mp.mpf(0)
    for n, (i, j) in enumerate(idx):
        xi_i = xi ** i
        e2 = eta ** (2 * j)
        v += c[n] * xi_i * e2
        dx += c[n] * ((i * xi ** (i - 1) if i else 0) - a * xi_i) * e2
        if j:
            de += c[n] * xi_i * 2 * j * eta ** (2 * j - 1)
    return v * ex, dx * ex, de * ex


_GL = {}


def _nodes(lo, hi, degree=5):
    """Gauss-Legendre nodes and weights on [lo, hi] (mpmath's own rule)."""
    if degree not in _GL:
        from mpmath.calculus.quadrature import GaussLegendre
        _GL[degree] = GaussLegendre(mp.mp).calc_nodes(degree, mp.mp.prec)
    h = (hi - lo) / 2
    return [(lo + h * (1 + t), h * w) for t, w in _GL[degree]]


def adiabatic(R, a):
    R = F(R)
    Rm = mp.mpf(R.numerator) / R.denominator
    E0, c0, idx, am = ritz_state(R, a)
    _, cp, _, _ = ritz_state(R + DELTA, a)
    _, cm, _, _ = ritz_state(R - DELTA, a)
    d = mp.mpf(DELTA.numerator) / DELTA.denominator

    def integrand(xi, eta, which):
        v, vx, ve = psi_and_partials(c0, idx, am, xi, eta)
        w = xi * xi - eta * eta
        if which == "norm":
            f2 = v * v
        elif which == "grad":   # |grad psi|^2 = 4/(R^2 w) [(xi^2-1) vx^2 + (1-eta^2) ve^2]
            f2 = 4 / (Rm * Rm * w) * ((xi * xi - 1) * vx * vx + (1 - eta * eta) * ve * ve)
        else:
            s = mp.sqrt((xi * xi - 1) * (1 - eta * eta))
            if which == "dR":
                vp = psi_and_partials(cp, idx, am, xi, eta)[0]
                vm = psi_and_partials(cm, idx, am, xi, eta)[0]
                g = (vp - vm) / (2 * d) - vx * xi * (xi * xi - 1) / (Rm * w) - ve * eta * (1 - eta * eta) / (Rm * w)
            else:            # d_theta
                g = vx * s * eta / w - ve * s * xi / w
            f2 = g * g
        return 2 * mp.pi * Rm ** 3 / 8 * w * f2 * 2      # factor 2: eta in [0,1] by symmetry

    # product Gauss-Legendre in xi = 1 + x^2, eta = 1 - y^2 (smooths the 1/(xi^2-eta^2) corner)
    Xmax = mp.sqrt(mp.mpf(46) / am)
    gx = _nodes(0, Xmax / 3) + _nodes(Xmax / 3, Xmax)
    gy = _nodes(0, mp.mpf(1) / 2) + _nodes(mp.mpf(1) / 2, 1)
    acc = {"norm": 0, "grad": 0, "dR": 0, "L2": 0}
    for x, wx in gx:
        xi = 1 + x * x
        for y, wy in gy:
            eta = 1 - y * y
            jac = 4 * x * y * wx * wy
            for k in acc:
                acc[k] += jac * integrand(xi, eta, k)

    def integ(which):
        return acc[which]

    norm = integ("norm")
    grad = integ("grad")
    dR2 = integ("dR")
    L2 = integ("L2")
    Ead = (dR2 + L2 / Rm ** 2) / (2 * MU) + grad / (8 * MU)
    return {"R": Rm, "E_el": E0, "norm": norm, "grad": grad, "dR2": dR2, "L2": L2, "E_ad": Ead}


def exponent(R):
    """Basis exponent a ~ p(R) from the separated-atoms estimate E_el ~ -1/2 - 1/R (any a > 0 is valid)."""
    x = (F(1, 2) + 1 / F(R)) / 2 * F(R) ** 2
    a = F(1)
    for _ in range(30):                       # rational square root by Newton on exact rationals
        a = (a + x / a) / 2
        a = F(round(a * 100), 100)
    return a


def main():
    t0 = time.time()
    rows = []
    for R in (F(2), F(10)):
        a = exponent(R)
        r = adiabatic(R, a)
        rows.append(r)
        print({k: mp.nstr(v, 12) for k, v in r.items()}, round(time.time() - t0), flush=True)
    print("1/(2M) =", mp.nstr(1 / (2 * M), 12))


if __name__ == "__main__":
    main()
