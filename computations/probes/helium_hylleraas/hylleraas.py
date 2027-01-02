#!/usr/bin/env python3
"""Helium ground state by Hylleraas Rayleigh-Ritz, exact rational matrices.

Preregistered in PREREGISTRATION.md (same directory) before the first run.
Basis s^a t^(2b) u^c e^(-zeta s), a + 2b + c <= omega, Z = 2, Hartree units.
Matrix elements are exact Fractions; the smallest generalised eigenvalue is computed with
mpmath at DPS digits (Cholesky of S, then eigsy). No float64 anywhere.
"""
import json
import sys
from fractions import Fraction as F
def factorial(n: int) -> int:
    r = 1
    for i in range(2, n + 1):
        r *= i
    return r
from pathlib import Path

_HERE = Path(__file__).resolve().parent
if str(_HERE.parents[2] / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[2] / "tools" / "qou-substrate" / "python"))

import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402

DPS = 50
set_compute_dps(DPS)
Z = 2


def basis(omega):
    return [(a, b, c) for a in range(omega + 1) for b in range(omega // 2 + 1)
            for c in range(omega + 1) if a + 2 * b + c <= omega]


def add(poly, key, coef):
    if coef:
        poly[key] = poly.get(key, 0) + coef


def mul(p, q):
    r = {}
    for (a1, b1, c1), x in p.items():
        for (a2, b2, c2), y in q.items():
            add(r, (a1 + a2, b1 + b2, c1 + c2), x * y)
    return r


def integrate(poly, zeta):
    """sum coef * int_{0<=t<=u<=s} s^a t^b u^c e^{-2 zeta s}."""
    tot = F(0)
    two_z = 2 * zeta
    for (a, b, c), coef in poly.items():
        assert a >= 0 and b >= 0 and c >= 0, (a, b, c)
        n = a + b + c + 2
        tot += F(coef) * F(factorial(n)) / (F(b + 1) * F(b + c + 2) * two_z ** (n + 1))
    return tot


# derivative of the polynomial prefactor of s^a t^(2b) u^c e^{-zeta s}; zeta is symbolic: keep
# the e^{-zeta s} derivative as a separate term with coefficient -zeta (passed in).
def dpsi(f, var, zeta):
    a, b, c = f
    p = {}
    if var == 's':
        add(p, (a - 1, 2 * b, c), a)
        add(p, (a, 2 * b, c), -zeta)
    elif var == 't':
        add(p, (a, 2 * b - 1, c), 2 * b)
    else:
        add(p, (a, 2 * b, c - 1), c)
    return p



# weights (polynomials in s,t,u)
w_diag = {(2, 0, 1): 1, (0, 2, 1): -1}           # u (s^2 - t^2)
w_su = {(1, 0, 2): 2, (1, 2, 0): -2}             # 2 s (u^2 - t^2), symmetrised below
w_tu = {(2, 1, 0): 2, (0, 1, 2): -2}             # 2 t (s^2 - u^2)
w_nuc = {(1, 0, 1): -4 * Z}                       # -Z (1/r1 + 1/r2) * u (s^2 - t^2) = -4 Z s u
w_ee = {(2, 0, 0): 1, (0, 2, 0): -1}              # (1/r12) * u (s^2 - t^2) = s^2 - t^2


def mono(f):
    a, b, c = f
    return {(a, 2 * b, c): 1}


def matrices(omega, zeta):
    B = basis(omega)
    n = len(B)
    S = [[F(0)] * n for _ in range(n)]
    H = [[F(0)] * n for _ in range(n)]
    for i in range(n):
        for j in range(i, n):
            fi, fj = B[i], B[j]
            pij = mul(mono(fi), mono(fj))
            s_ij = integrate(mul(w_diag, pij), zeta)
            ds = {v: (dpsi(fi, v, zeta), dpsi(fj, v, zeta)) for v in 'stu'}
            kin = {}
            for v in 'stu':
                for k, x in mul(w_diag, mul(*ds[v])).items():
                    add(kin, k, x)
            cross_su = mul(ds['s'][0], ds['u'][1])
            for k, x in mul(ds['u'][0], ds['s'][1]).items():
                add(cross_su, k, x)
            cross_tu = mul(ds['t'][0], ds['u'][1])
            for k, x in mul(ds['u'][0], ds['t'][1]).items():
                add(cross_tu, k, x)
            # 2s(u^2-t^2) psi_s psi_u symmetrised: s(u^2-t^2)(psi_s phi_u + psi_u phi_s)
            for k, x in mul({(1, 0, 2): 1, (1, 2, 0): -1}, cross_su).items():
                add(kin, k, x)
            for k, x in mul({(2, 1, 0): 1, (0, 1, 2): -1}, cross_tu).items():
                add(kin, k, x)
            h_ij = (integrate(kin, zeta) + integrate(mul(w_nuc, pij), zeta)
                    + integrate(mul(w_ee, pij), zeta))
            S[i][j] = S[j][i] = s_ij
            H[i][j] = H[j][i] = h_ij
    return B, S, H


def lowest(S, H):
    n = len(S)
    Sm = mp.matrix([[mp.mpf(x.numerator) / x.denominator for x in row] for row in S])
    Hm = mp.matrix([[mp.mpf(x.numerator) / x.denominator for x in row] for row in H])
    L = mp.cholesky(Sm)
    Li = mp.inverse(L)
    A = Li * Hm * Li.T
    A = (A + A.T) / 2
    ev = mp.eigsy(A, eigvals_only=True)
    return min(ev[k] for k in range(n))


def main():
    omegas = [int(x) for x in sys.argv[1:]] or list(range(9))
    grid = [F(k, 16) for k in range(24, 65)]
    out = []
    for omega in omegas:
        best = None
        for zeta in grid:
            _, S, H = matrices(omega, zeta)
            e = lowest(S, H)
            if best is None or e < best[1]:
                best = (zeta, e)
        zeta, e = best
        edge = zeta in (grid[0], grid[-1])
        if edge:  # preregistered rule: extend the grid by 8 steps on that side
            step = F(1, 16)
            ext = ([grid[0] - step * k for k in range(1, 9)] if zeta == grid[0]
                   else [grid[-1] + step * k for k in range(1, 9)])
            for z2 in ext:
                _, S, H = matrices(omega, z2)
                e2 = lowest(S, H)
                if e2 < e:
                    zeta, e = z2, e2
        rec = {"omega": omega, "n": len(basis(omega)), "zeta": str(zeta), "E": mp.nstr(e, 30),
               "zeta_on_grid_edge": edge}
        print(json.dumps(rec, default=_mpf_strict_json_default), flush=True)
        out.append(rec)
    ref = mp.mpf("-2.903724377034119598311")
    wit = {"scriptFile": Path(__file__).name, "probe": "helium_hylleraas", "preregistration": "PREREGISTRATION.md", "Z": Z,
           "units": "Hartree", "dps": DPS, "results": out,
           "reference_computed_not_measured": mp.nstr(ref, 22),
           "reference_source": "Schwartz 2006, arXiv:math-ph/0605018"}
    atomic_write_json(
        _HERE / "helium-hylleraas.witness.json",
        q0_stamped(wit, "independent", "atomic problem at classical coupling; the producer never reads q0"),
        indent=1, ensure_ascii=True)
    return out


if __name__ == "__main__":
    main()
